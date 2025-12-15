const express = require('express');
const router = express.Router();

module.exports = (db) => {
  // GET all zone leaders
  router.get('/', (req, res) => {
    try {
      const page = parseInt(req.query.page) || 1;
      const limit = parseInt(req.query.limit) || 15;
      const search = req.query.search || '';
      const offset = (page - 1) * limit;

      console.log('Fetching zone leaders with your database structure');

      // Match YOUR database column names exactly
      let query = `
        SELECT 
          z.ZoneLeader_ID as id,
          z.Resident_ID as resident_id,
          z.Status as status,
          z.Date_Assigned as date_assigned,
          z.Emergency_Contact as emergency_contact,
          z.Blood_Type as blood_type,
          z.Medical_Notes as medical_notes,
          z.Zone as zone,
          r.first_name,
          r.last_name,
          r.email,
          r.contact,
          r.gender,
          r.age,
          r.birthdate,
          r.is_pwd,
          r.is_active,
          r.role_id
        FROM zone_leaders z
        LEFT JOIN residents r ON z.Resident_ID = r.resident_id
        ORDER BY z.ZoneLeader_ID DESC
        LIMIT ? OFFSET ?
      `;

      const countQuery = 'SELECT COUNT(*) as total FROM zone_leaders';

      // Get total count
      db.query(countQuery, (countErr, countResult) => {
        if (countErr) {
          console.error('Count error:', countErr);
          return res.status(500).json({
            success: false,
            error: 'Failed to count zone leaders',
            details: countErr.message
          });
        }

        const totalRows = countResult[0]?.total || 0;
        const totalPages = Math.ceil(totalRows / limit);

        // Get paginated data
        db.query(query, [limit, offset], (err, results) => {
          if (err) {
            console.error('Query error:', err);
            return res.status(500).json({
              success: false,
              error: 'Failed to fetch zone leaders',
              details: err.message
            });
          }

          console.log(`Found ${results.length} zone leaders`);

          // Transform to match frontend expectations
          const formattedResults = results.map(row => ({
            id: row.id,
            resident_id: row.resident_id,
            status: row.status,
            date_assigned: row.date_assigned,
            emergency_contact: row.emergency_contact,
            blood_type: row.blood_type,
            medical_notes: row.medical_notes,
            zone: row.zone,
            first_name: row.first_name || 'Unknown',
            last_name: row.last_name || 'Resident',
            email: row.email || '',
            contact: row.contact || '',
            gender: row.gender || '',
            age: row.age,
            birthdate: row.birthdate,
            is_pwd: row.is_pwd,
            is_active: row.is_active,
            role_id: row.role_id || 1
          }));

          res.json({
            success: true,
            data: formattedResults,
            currentPage: page,
            totalPages: totalPages,
            totalRows: totalRows
          });
        });
      });
      
    } catch (error) {
      console.error('Server error:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error',
        details: error.message
      });
    }
  });

  // GET single zone leader by ID
  router.get('/:id', (req, res) => {
    const { id } = req.params;
    
    console.log('Getting zone leader by ID:', id);
    
    const query = `
      SELECT 
        z.ZoneLeader_ID as id,
        z.Resident_ID as resident_id,
        z.Status as status,
        z.Date_Assigned as date_assigned,
        z.Emergency_Contact as emergency_contact,
        z.Blood_Type as blood_type,
        z.Medical_Notes as medical_notes,
        z.Zone as zone,
        r.first_name,
        r.last_name,
        r.email,
        r.contact,
        r.gender,
        r.age,
        r.birthdate,
        r.is_pwd,
        r.is_active,
        r.role_id
      FROM zone_leaders z
      LEFT JOIN residents r ON z.Resident_ID = r.resident_id
      WHERE z.ZoneLeader_ID = ?
    `;
    
    db.query(query, [id], (err, results) => {
      if (err) {
        console.error('Database error:', err);
        return res.status(500).json({
          success: false,
          error: 'Database query failed'
        });
      }
      
      if (results.length === 0) {
        return res.status(404).json({
          success: false,
          error: 'Zone leader not found'
        });
      }
      
      const row = results[0];
      const formattedData = {
        id: row.id,
        resident_id: row.resident_id,
        status: row.status,
        date_assigned: row.date_assigned,
        emergency_contact: row.emergency_contact,
        blood_type: row.blood_type,
        medical_notes: row.medical_notes,
        zone: row.zone,
        first_name: row.first_name || 'Unknown',
        last_name: row.last_name || 'Resident',
        email: row.email || '',
        contact: row.contact || '',
        gender: row.gender || '',
        age: row.age,
        birthdate: row.birthdate,
        is_pwd: row.is_pwd,
        is_active: row.is_active,
        role_id: row.role_id || 1
      };
      
      res.json({
        success: true,
        data: formattedData
      });
    });
  });

  // PUT - Update existing zone leader
  router.put('/:id', (req, res) => {
    const { id } = req.params;
    const {
      status,
      date_assigned,
      emergency_contact,
      blood_type,
      medical_notes,
      zone
    } = req.body;

    console.log(`Updating zone leader ID: ${id}`);
    console.log('Update data:', req.body);

    // Validate required fields
    if (!zone) {
      return res.status(400).json({
        success: false,
        error: 'Zone is required'
      });
    }

    if (!status) {
      return res.status(400).json({
        success: false,
        error: 'Status is required'
      });
    }

    // Build dynamic update query based on YOUR database columns
    const updates = [];
    const values = [];

    if (status !== undefined) {
      updates.push('Status = ?');
      values.push(status);
    }
    
    if (zone !== undefined) {
      updates.push('Zone = ?');
      values.push(zone);
    }
    
    if (date_assigned !== undefined) {
      updates.push('Date_Assigned = ?');
      values.push(date_assigned);
    }
    
    if (emergency_contact !== undefined) {
      updates.push('Emergency_Contact = ?');
      values.push(emergency_contact);
    }
    
    if (blood_type !== undefined) {
      updates.push('Blood_Type = ?');
      values.push(blood_type || null);
    }
    
    if (medical_notes !== undefined) {
      updates.push('Medical_Notes = ?');
      values.push(medical_notes || null);
    }

    if (updates.length === 0) {
      return res.status(400).json({
        success: false,
        error: 'No valid fields to update'
      });
    }

    // Add the ID to the values array for WHERE clause
    values.push(id);

    const query = `
      UPDATE zone_leaders 
      SET ${updates.join(', ')}
      WHERE ZoneLeader_ID = ?
    `;

    console.log('Update query:', query);
    console.log('Values:', values);

    db.query(query, values, (err, result) => {
      if (err) {
        console.error('Update error:', err);
        return res.status(500).json({
          success: false,
          error: 'Failed to update zone leader',
          details: err.message,
          sqlMessage: err.sqlMessage
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({
          success: false,
          error: `Zone leader with ID ${id} not found`
        });
      }

      // Get the updated record
      const getQuery = `
        SELECT 
          z.ZoneLeader_ID as id,
          z.Resident_ID as resident_id,
          z.Status as status,
          z.Date_Assigned as date_assigned,
          z.Emergency_Contact as emergency_contact,
          z.Blood_Type as blood_type,
          z.Medical_Notes as medical_notes,
          z.Zone as zone,
          r.first_name,
          r.last_name,
          r.email,
          r.contact,
          r.gender,
          r.age,
          r.birthdate,
          r.is_pwd,
          r.is_active,
          r.role_id
        FROM zone_leaders z
        LEFT JOIN residents r ON z.Resident_ID = r.resident_id
        WHERE z.ZoneLeader_ID = ?
      `;

      db.query(getQuery, [id], (getErr, results) => {
        if (getErr) {
          console.error('Get updated record error:', getErr);
          // Still return success since update worked
          return res.json({
            success: true,
            message: 'Zone leader updated successfully!',
            data: {
              id: parseInt(id),
              zone,
              status,
              date_assigned,
              emergency_contact,
              blood_type,
              medical_notes
            }
          });
        }

        const row = results[0];
        const formattedData = {
          id: row.id,
          zoneleader_id: row.id, // Add this for frontend compatibility
          resident_id: row.resident_id,
          status: row.status,
          date_assigned: row.date_assigned,
          emergency_contact: row.emergency_contact,
          blood_type: row.blood_type,
          medical_notes: row.medical_notes,
          zone: row.zone,
          first_name: row.first_name || 'Unknown',
          last_name: row.last_name || 'Resident',
          email: row.email || '',
          contact: row.contact || '',
          gender: row.gender || '',
          age: row.age,
          birthdate: row.birthdate,
          is_pwd: row.is_pwd,
          is_active: row.is_active,
          role_id: row.role_id || 1
        };

        res.json({
          success: true,
          message: 'Zone leader updated successfully!',
          data: formattedData
        });
      });
    });
  });

  // POST - Create new zone leader
  router.post('/', (req, res) => {
    const {
      resident_id,
      status = 'active',
      date_assigned,
      emergency_contact,
      blood_type,
      medical_notes,
      zone
    } = req.body;

    console.log('Creating zone leader with data:', req.body);

    // Validate
    if (!resident_id || !zone) {
      return res.status(400).json({
        success: false,
        error: 'Resident ID and Zone are required'
      });
    }

    // Match YOUR database column names exactly
    const query = `
      INSERT INTO zone_leaders (
        Resident_ID,
        Status,
        Date_Assigned,
        Emergency_Contact,
        Blood_Type,
        Medical_Notes,
        Zone
      ) VALUES (?, ?, ?, ?, ?, ?, ?)
    `;

    const values = [
      resident_id,
      status,
      date_assigned || new Date().toISOString().split('T')[0],
      emergency_contact || '',
      blood_type || '',
      medical_notes || '',
      zone
    ];

    console.log('Insert values:', values);

    db.query(query, values, (err, result) => {
      if (err) {
        console.error('Insert error:', err);
        return res.status(500).json({
          success: false,
          error: 'Failed to create zone leader',
          details: err.message
        });
      }

      // Also update resident's role to 1 (zone leader)
      const updateResidentQuery = 'UPDATE residents SET role_id = 1 WHERE resident_id = ?';
      db.query(updateResidentQuery, [resident_id], (updateErr) => {
        if (updateErr) {
          console.error('Update resident error:', updateErr);
          // Continue anyway
        }

        // Get the newly created record
        const getQuery = `
          SELECT 
            z.ZoneLeader_ID as id,
            z.Resident_ID as resident_id,
            z.Status as status,
            z.Date_Assigned as date_assigned,
            z.Emergency_Contact as emergency_contact,
            z.Blood_Type as blood_type,
            z.Medical_Notes as medical_notes,
            z.Zone as zone
          FROM zone_leaders z
          WHERE z.ZoneLeader_ID = ?
        `;

        db.query(getQuery, [result.insertId], (getErr, newResults) => {
          if (getErr) {
            console.error('Get new record error:', getErr);
            return res.status(201).json({
              success: true,
              message: 'Zone leader assigned successfully!',
              data: {
                id: result.insertId,
                resident_id,
                status,
                date_assigned: values[2],
                emergency_contact: values[3],
                blood_type: values[4],
                medical_notes: values[5],
                zone: values[6]
              }
            });
          }

          res.status(201).json({
            success: true,
            message: 'Zone leader assigned successfully!',
            data: newResults[0]
          });
        });
      });
    });
  });

  // DELETE - Remove zone leader
  router.delete('/:id', (req, res) => {
    const { id } = req.params;
    
    console.log('Deleting zone leader ID:', id);
    
    // First get the resident_id before deleting
    const getQuery = 'SELECT Resident_ID FROM zone_leaders WHERE ZoneLeader_ID = ?';
    
    db.query(getQuery, [id], (err, result) => {
      if (err) {
        console.error('Get error:', err);
        return res.status(500).json({
          success: false,
          error: 'Database error'
        });
      }
      
      if (result.length === 0) {
        return res.status(404).json({
          success: false,
          error: 'Zone leader not found'
        });
      }
      
      const residentId = result[0].Resident_ID;
      
      // Delete from zone_leaders
      const deleteQuery = 'DELETE FROM zone_leaders WHERE ZoneLeader_ID = ?';
      
      db.query(deleteQuery, [id], (deleteErr, deleteResult) => {
        if (deleteErr) {
          console.error('Delete error:', deleteErr);
          return res.status(500).json({
            success: false,
            error: 'Failed to delete zone leader'
          });
        }
        
        // Update resident role back to regular (role_id = 2)
        const updateQuery = 'UPDATE residents SET role_id = 2 WHERE resident_id = ?';
        db.query(updateQuery, [residentId], (updateErr) => {
          if (updateErr) {
            console.error('Update error:', updateErr);
            // Continue anyway
          }
          
          res.json({
            success: true,
            message: 'Zone leader removed successfully!'
          });
        });
      });
    });
  });

  // Test endpoint
  router.get('/test/structure', (req, res) => {
    const query = `
      SELECT 
        ZoneLeader_ID,
        Resident_ID,
        Status,
        Date_Assigned,
        Emergency_Contact,
        Blood_Type,
        Medical_Notes,
        Zone
      FROM zone_leaders 
      LIMIT 5
    `;
    
    db.query(query, (err, results) => {
      if (err) {
        console.error('Structure test error:', err);
        return res.status(500).json({
          success: false,
          error: 'Failed to test structure',
          details: err.message
        });
      }
      
      res.json({
        success: true,
        message: 'Database structure test',
        sampleData: results,
        columnNames: results.length > 0 ? Object.keys(results[0]) : []
      });
    });
  });

  return router;
};