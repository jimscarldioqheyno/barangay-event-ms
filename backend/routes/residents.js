// routes/residents.js
const express = require('express');
const router = express.Router();

// Helper function to calculate age from birthdate
function calculateAgeFromBirthdate(birthdate) {
  if (!birthdate) return 0;
  
  const birthDate = new Date(birthdate);
  const today = new Date();
  let age = today.getFullYear() - birthDate.getFullYear();
  const monthDiff = today.getMonth() - birthDate.getMonth();
  
  if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
    age--;
  }
  
  return age;
}

module.exports = (db) => {
  // GET all residents with pagination
  router.get('/', (req, res) => {
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 5;
    const search = req.query.search || '';
    const offset = (page - 1) * limit;
    const searchTerm = `%${search}%`;

    const countQuery = `
      SELECT COUNT(*) AS total 
      FROM residents 
      WHERE first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR zone LIKE ?
    `;

    const dataQuery = `
      SELECT *, birthdate
      FROM residents 
      WHERE first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR zone LIKE ? 
      ORDER BY resident_id DESC
      LIMIT ? OFFSET ?
    `;

    db.query(countQuery, [searchTerm, searchTerm, searchTerm, searchTerm], (err, countResult) => {
      if (err) {
        console.error('Error counting residents:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to count residents',
          sqlMessage: err.sqlMessage 
        });
      }

      const totalRows = countResult[0].total;
      const totalPages = Math.ceil(totalRows / limit);

      db.query(dataQuery, [searchTerm, searchTerm, searchTerm, searchTerm, limit, offset], (err, dataResult) => {
        if (err) {
          console.error('Error fetching residents:', err);
          return res.status(500).json({ 
            success: false,
            error: 'Failed to fetch residents',
            sqlMessage: err.sqlMessage 
          });
        }

        // Convert events_joined from string to array for frontend
        const processedData = dataResult.map(resident => ({
          ...resident,
          events_joined: resident.events_joined && resident.events_joined !== ''
            ? resident.events_joined.split(',').filter(e => e.trim() !== '')
            : []
        }));

        res.json({
          success: true,
          data: processedData,
          currentPage: page,
          totalPages,
          total: totalRows
        });
      });
    });
  });

  // GET search residents for CFAG (exclude existing CFAG members)
  router.get('/search/cfag', (req, res) => {
    const { search = '' } = req.query;
    const searchTerm = `%${search}%`;
    
    // Get all resident IDs that are already in CFAG
    const cfagQuery = 'SELECT resident_id FROM cfag_members';
    
    db.query(cfagQuery, (err, cfagResult) => {
      if (err) {
        console.error('Error fetching CFAG members:', err);
        return res.status(500).json({
          success: false,
          error: 'Database error fetching CFAG members'
        });
      }
      
      const cfagResidentIds = cfagResult.map(row => row.resident_id);
      
      // Build query to search residents
      let query = `
        SELECT 
          resident_id,
          first_name,
          last_name,
          email,
          zone,
          age,
          birthdate,
          gender,
          contact,
          is_pwd,
          is_active
        FROM residents
        WHERE is_active = 1
          AND (first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR contact LIKE ?)
      `;
      
      const queryParams = [searchTerm, searchTerm, searchTerm, searchTerm];
      
      // If there are CFAG members, exclude them
      if (cfagResidentIds.length > 0) {
        const placeholders = cfagResidentIds.map(() => '?').join(',');
        query += ` AND resident_id NOT IN (${placeholders})`;
        queryParams.push(...cfagResidentIds);
      }
      
      query += ` ORDER BY first_name, last_name LIMIT 50`;
      
      db.query(query, queryParams, (err, result) => {
        if (err) {
          console.error('Error searching residents for CFAG:', err);
          return res.status(500).json({
            success: false,
            error: 'Failed to search residents'
          });
        }
        
        res.json({
          success: true,
          data: result,
          count: result.length
        });
      });
    });
  });

  // GET search all residents (quick search without pagination)
  router.get('/search', (req, res) => {
    const { search = '', limit = 50 } = req.query;
    const searchTerm = `%${search}%`;
    
    const query = `
      SELECT 
        resident_id,
        first_name,
        last_name,
        email,
        zone,
        age,
        birthdate,
        gender,
        contact,
        is_pwd,
        is_active
      FROM residents
      WHERE is_active = 1
        AND (first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR contact LIKE ?)
      ORDER BY first_name, last_name
      LIMIT ?
    `;
    
    db.query(query, [searchTerm, searchTerm, searchTerm, searchTerm, parseInt(limit)], (err, result) => {
      if (err) {
        console.error('Error searching residents:', err);
        return res.status(500).json({
          success: false,
          error: 'Failed to search residents'
        });
      }
      
      res.json({
        success: true,
        data: result,
        count: result.length
      });
    });
  });

  // GET single resident by ID
  router.get('/:id', (req, res) => {
    const { id } = req.params;

    const query = `SELECT *, birthdate FROM residents WHERE resident_id = ?`;

    db.query(query, [id], (err, result) => {
      if (err) {
        console.error('Error fetching resident:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to fetch resident',
          sqlMessage: err.sqlMessage 
        });
      }

      if (result.length === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Resident not found' 
        });
      }

      const resident = result[0];
      
      // Convert events_joined from string to array
      resident.events_joined = resident.events_joined && resident.events_joined !== ''
        ? resident.events_joined.split(',').filter(e => e.trim() !== '')
        : [];

      res.json({ 
        success: true,
        data: resident 
      });
    });
  });

  // POST - Create new resident
  router.post('/', (req, res) => {
    const { 
      first_name, 
      last_name, 
      age, 
      birthdate,
      gender, 
      contact, 
      email, 
      zone,
      is_pwd = false,
      is_active = true,
      events_joined = [],
      pwd_category = '',
      remarks = ''
    } = req.body;

    console.log('POST request received:', req.body);

    if (!first_name || !last_name || !email || !zone || !gender || !contact) {
      return res.status(400).json({ 
        success: false,
        error: 'Required fields are missing: first_name, last_name, email, zone, gender, contact' 
      });
    }

    // Use birthdate if provided, otherwise fallback to age
    const finalBirthdate = birthdate || null;
    const finalAge = birthdate ? calculateAgeFromBirthdate(birthdate) : (age || 0);

    console.log('Calculated values:', { finalBirthdate, finalAge });

    // Convert events array to comma-separated string for MySQL
    // Use empty string if no events
    const eventsJoinedStr = Array.isArray(events_joined) && events_joined.length > 0
      ? events_joined.join(',')
      : '';

    const insertQuery = `
      INSERT INTO residents (
        first_name, last_name, age, birthdate, gender, contact, email, zone,
        is_pwd, is_active, events_joined, pwd_category, remarks
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `;

    console.log('SQL Query:', insertQuery);
    console.log('Parameters:', [
      first_name, last_name, finalAge, finalBirthdate, gender, contact, email, zone,
      is_pwd ? 1 : 0, is_active ? 1 : 0, eventsJoinedStr, pwd_category, remarks
    ]);

    db.query(insertQuery, [
      first_name, last_name, finalAge, finalBirthdate, gender, contact, email, zone,
      is_pwd ? 1 : 0, is_active ? 1 : 0, eventsJoinedStr, pwd_category, remarks
    ], (err, result) => {
      if (err) {
        console.error('Database error:', err);
        console.error('SQL Error code:', err.code);
        console.error('SQL Error message:', err.sqlMessage);
        return res.status(500).json({ 
          success: false,
          error: 'Database error',
          sqlMessage: err.sqlMessage,
          code: err.code 
        });
      }

      const newResident = {
        resident_id: result.insertId,
        first_name,
        last_name,
        age: finalAge,
        birthdate: finalBirthdate,
        gender,
        contact,
        email,
        zone,
        is_pwd: is_pwd ? 1 : 0,
        is_active: is_active ? 1 : 0,
        events_joined,
        pwd_category,
        remarks
      };

      res.status(201).json({
        success: true,
        message: 'Resident added successfully!',
        data: newResident
      });
    });
  });

  // PUT - Update resident (FIXED VERSION)
  router.put('/:id', (req, res) => {
    const { id } = req.params;
    const { 
      first_name, 
      last_name, 
      age, 
      birthdate,
      gender, 
      contact, 
      email, 
      zone,
      is_pwd = false,
      is_active = true,
      events_joined = [],
      pwd_category = '',
      remarks = ''
    } = req.body;

    console.log('PUT request received for ID:', id);
    console.log('Request body:', req.body);

    // Validate required fields
    if (!first_name || !last_name || !email || !zone || !gender || !contact) {
      return res.status(400).json({ 
        success: false,
        error: 'Required fields are missing: first_name, last_name, email, zone, gender, contact' 
      });
    }

    // Calculate age from birthdate if provided
    let finalAge = age || 0;
    let finalBirthdate = birthdate || null;
    
    if (birthdate) {
      finalAge = calculateAgeFromBirthdate(birthdate);
    }

    console.log('Calculated values:', { finalBirthdate, finalAge });

    // Convert events array to comma-separated string for MySQL
    // Use empty string if no events (to match database default)
    const eventsJoinedStr = Array.isArray(events_joined) && events_joined.length > 0
      ? events_joined.join(',')
      : '';

    // Build the SQL query
    const updateQuery = `
      UPDATE residents 
      SET 
        first_name = ?, 
        last_name = ?, 
        age = ?, 
        birthdate = ?,
        gender = ?, 
        contact = ?, 
        email = ?, 
        zone = ?,
        is_pwd = ?,
        is_active = ?,
        events_joined = ?,
        pwd_category = ?,
        remarks = ?
      WHERE resident_id = ?
    `;

    const params = [
      first_name, 
      last_name, 
      finalAge, 
      finalBirthdate, 
      gender, 
      contact, 
      email, 
      zone,
      is_pwd ? 1 : 0,  // Convert boolean to 1/0 for MySQL
      is_active ? 1 : 0, // Convert boolean to 1/0 for MySQL
      eventsJoinedStr, 
      pwd_category, 
      remarks, 
      id
    ];

    console.log('SQL Query:', updateQuery);
    console.log('Parameters:', params);

    db.query(updateQuery, params, (err, result) => {
      if (err) {
        console.error('Database error:', err);
        console.error('SQL Error code:', err.code);
        console.error('SQL Error message:', err.sqlMessage);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to update resident',
          sqlMessage: err.sqlMessage,
          code: err.code
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Resident not found' 
        });
      }

      // Return the updated resident data
      const updatedResident = {
        resident_id: parseInt(id),
        first_name,
        last_name,
        age: finalAge,
        birthdate: finalBirthdate,
        gender,
        contact,
        email,
        zone,
        is_pwd: is_pwd ? 1 : 0,
        is_active: is_active ? 1 : 0,
        events_joined,
        pwd_category,
        remarks
      };

      console.log('Update successful:', updatedResident);

      res.json({ 
        success: true,
        message: 'Resident updated successfully!',
        data: updatedResident
      });
    });
  });

  // DELETE resident
  router.delete('/:id', (req, res) => {
    const { id } = req.params;

    const deleteQuery = `DELETE FROM residents WHERE resident_id = ?`;

    db.query(deleteQuery, [id], (err, result) => {
      if (err) {
        console.error('Error deleting resident:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to delete resident',
          sqlMessage: err.sqlMessage 
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Resident not found' 
        });
      }

      res.json({ 
        success: true,
        message: 'Resident deleted successfully!' 
      });
    });
  });

  // Test endpoint
  router.get('/test/connection', (req, res) => {
    res.json({ 
      success: true, 
      message: 'Residents API is working',
      timestamp: new Date().toISOString()
    });
  });

  // Test CFAG search endpoint
  router.get('/test/cfag-search', (req, res) => {
    res.json({ 
      success: true, 
      message: 'CFAG search endpoint is available',
      endpoint: '/residents/search/cfag',
      example: '/residents/search/cfag?search=john'
    });
  });

  return router;
};