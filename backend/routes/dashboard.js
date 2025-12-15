const express = require('express');
const router = express.Router();

module.exports = (db) => {
  // GET total residents count
  router.get('/residents', (req, res) => {
    const query = `
      SELECT COUNT(*) AS total_residents
      FROM residents
    `;

    db.query(query, (err, results) => {
      if (err) {
        console.error('Error fetching residents:', err);
        return res.status(500).json({ error: err });
      }

      const count = results[0]?.total_residents || 0;
      console.log('Total residents count:', count);
      res.json({ data: { total_residents: count } });
    });
  });

  // GET total zone leaders count
  router.get('/leaders', (req, res) => {
    const query = `
      SELECT COUNT(*) AS total_leaders
      FROM zone_leaders
    `;

    db.query(query, (err, results) => {
      if (err) {
        console.error('Error fetching zone leaders:', err);
        return res.status(500).json({ error: err });
      }

      const count = results[0]?.total_leaders || 0;
      console.log('Zone leaders count:', count);
      res.json({ data: { total_leaders: count } });
    });
  });

  // GET CFAG members count - returns BOTH total and active counts
  router.get('/cfag-members', (req, res) => {
    const query = `
      SELECT 
        COUNT(*) AS total_members,
        SUM(CASE WHEN status = 'active' THEN 1 ELSE 0 END) AS active_members,
        SUM(CASE WHEN status = 'inactive' THEN 1 ELSE 0 END) AS inactive_members,
        SUM(CASE WHEN status = 'suspended' THEN 1 ELSE 0 END) AS suspended_members
      FROM cfag_members
    `;

    db.query(query, (err, results) => {
      if (err) {
        console.error('Error fetching CFAG members:', err);
        return res.status(500).json({ error: err });
      }

      const data = results[0];
      const responseData = {
        total_members: data?.total_members || 0,
        active_members: data?.active_members || 0,
        inactive_members: data?.inactive_members || 0,
        suspended_members: data?.suspended_members || 0
      };
      
      console.log('CFAG members count:', responseData);
      res.json({ data: responseData });
    });
  });

  // GET total participants count
  router.get('/participants', (req, res) => {
    const query = `
      SELECT COUNT(*) AS total_participants
      FROM event_participations
    `;

    db.query(query, (err, results) => {
      if (err) {
        console.error('Error fetching participants:', err);
        return res.status(500).json({ error: err });
      }

      const count = results[0]?.total_participants || 0;
      console.log('Total participants count:', count);
      res.json({ data: { total_participants: count } });
    });
  });

  // GET participation analytics
  router.get('/participation-analytics', (req, res) => {
    const query = `
      SELECT 
        r.age,
        r.gender,
        e.event_name
      FROM event_participations ep
      JOIN residents r ON ep.resident_id = r.resident_id
      JOIN events e ON ep.event_id = e.event_id
    `;

    db.query(query, (err, results) => {
      if (err) return res.status(500).json({ error: err });

      const ageGroups = {
        '0-17': 0,
        '18-25': 0,
        '26-35': 0,
        '36-45': 0,
        '46+': 0,
      };
      const genderCounts = {
        Male: 0,
        Female: 0,
      };
      const eventCounts = {};

      results.forEach(({ age, gender, event_name }) => {
        if (age <= 17) ageGroups['0-17']++;
        else if (age <= 25) ageGroups['18-25']++;
        else if (age <= 35) ageGroups['26-35']++;
        else if (age <= 45) ageGroups['36-45']++;
        else ageGroups['46+']++;

        const normalizedGender = gender?.trim().toLowerCase();

        if (normalizedGender === 'male') {
          genderCounts.Male++;
        } else if (normalizedGender === 'female') {
          genderCounts.Female++;
        } else {
          console.warn(`Unknown gender value: "${gender}"`);
        }
        
        if (eventCounts[event_name]) {
          eventCounts[event_name]++;
        } else {
          eventCounts[event_name] = 1;
        }
      });

      res.json({
        ageDistribution: ageGroups,
        genderDistribution: genderCounts,
        eventParticipation: eventCounts,
      });
    });
  });

  // GET participation records with program information
  router.get('/participation-data', (req, res) => {
    const query = `
      SELECT 
        ep.event_participation_id,
        ep.resident_id,
        ep.event_id,
        ep.program_id,
        r.age,
        r.gender,
        ep2.program,
        e.event_name
      FROM event_participations ep
      JOIN residents r ON ep.resident_id = r.resident_id
      JOIN event_program ep2 ON ep.program_id = ep2.program_id
      JOIN events e ON ep.event_id = e.event_id
      ORDER BY ep.event_participation_id
    `;

    db.query(query, (err, results) => {
      if (err) return res.status(500).json({ error: err });

      res.json({ data: results });
    });
  });

  return router;
};