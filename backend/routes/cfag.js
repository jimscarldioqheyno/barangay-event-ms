const express = require('express');
const router = express.Router();

// Helper function to parse JSON fields - MOVED TO TOP LEVEL
const parseJSONField = (field, defaultValue = []) => {
  if (!field) return defaultValue;
  try {
    return typeof field === 'string' ? JSON.parse(field) : field;
  } catch (e) {
    console.error('Error parsing JSON field:', e);
    return defaultValue;
  }
};

// Helper function to get CFAG member by ID - UPDATED VERSION
function getCFAGMemberById(id, db, callback) {
  const query = `
    SELECT 
      cfag_members.*,
      COALESCE(residents.first_name, '') as first_name,
      COALESCE(residents.last_name, '') as last_name,
      residents.age,
      residents.birthdate,
      residents.zone,
      residents.contact,
      residents.gender,
      residents.email,
      residents.is_pwd,
      residents.is_active AS resident_is_active
    FROM cfag_members
    LEFT JOIN residents ON cfag_members.resident_id = residents.resident_id
    WHERE cfag_members.id = ?
  `;

  db.query(query, [id], (err, result) => {
    if (err) {
      return callback(err);
    }

    if (result.length === 0) {
      return callback(null, null);
    }

    const member = result[0];
    
    // Parse JSON fields
    member.skills = parseJSONField(member.skills, []);
    member.certifications = parseJSONField(member.certifications, []);
    member.availability = parseJSONField(member.availability, []);

    callback(null, member);
  });
}

// Simplified helper function for updates
function getCFAGMemberBasic(id, db, callback) {
  const query = `SELECT * FROM cfag_members WHERE id = ?`;
  
  db.query(query, [id], (err, result) => {
    if (err) {
      return callback(err);
    }

    if (result.length === 0) {
      return callback(null, null);
    }

    const member = result[0];
    
    // Parse JSON fields
    member.skills = parseJSONField(member.skills, []);
    member.certifications = parseJSONField(member.certifications, []);
    member.availability = parseJSONField(member.availability, []);

    callback(null, member);
  });
}

module.exports = (db) => {
  // GET all CFAG members with pagination
  router.get('/', (req, res) => {
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 15;
    const search = req.query.search || '';
    const offset = (page - 1) * limit;
    const searchTerm = `%${search}%`;

    const countQuery = `
      SELECT COUNT(*) AS total
      FROM cfag_members
      JOIN residents ON cfag_members.resident_id = residents.resident_id
      WHERE (residents.first_name LIKE ? OR residents.last_name LIKE ? OR residents.email LIKE ? OR residents.zone LIKE ?)
    `;

    const dataQuery = `
      SELECT 
        residents.resident_id, 
        residents.first_name, 
        residents.last_name, 
        residents.age, 
        residents.birthdate,
        residents.email, 
        residents.gender, 
        residents.contact, 
        residents.zone,
        residents.is_pwd,
        residents.is_active AS resident_is_active,
        cfag_members.id, 
        cfag_members.status,
        cfag_members.position,
        cfag_members.skills,
        cfag_members.certifications,
        cfag_members.availability,
        cfag_members.emergency_contact,
        cfag_members.blood_type,
        cfag_members.medical_conditions,
        cfag_members.date_joined,
        cfag_members.notes,
        cfag_members.created_at,
        cfag_members.updated_at
      FROM cfag_members
      JOIN residents ON cfag_members.resident_id = residents.resident_id
      WHERE (residents.first_name LIKE ? OR residents.last_name LIKE ? OR residents.email LIKE ? OR residents.zone LIKE ?)
      ORDER BY cfag_members.id DESC
      LIMIT ? OFFSET ?
    `;

    // Execute count query
    db.query(countQuery, [searchTerm, searchTerm, searchTerm, searchTerm], (err, countResult) => {
      if (err) {
        console.error('Error counting CFAG members:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to count CFAG members',
          message: err.message 
        });
      }

      const totalRows = countResult[0].total;
      const totalPages = Math.ceil(totalRows / limit);

      // Execute data query
      db.query(dataQuery, [searchTerm, searchTerm, searchTerm, searchTerm, limit, offset], (err, dataResult) => {
        if (err) {
          console.error('Error fetching CFAG members:', err);
          return res.status(500).json({ 
            success: false,
            error: 'Failed to fetch CFAG members',
            message: err.message 
          });
        }

        // Process the data
        const processedData = dataResult.map(member => ({
          ...member,
          skills: parseJSONField(member.skills, []),
          certifications: parseJSONField(member.certifications, []),
          availability: parseJSONField(member.availability, [])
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

  // POST - Add new CFAG member
  router.post('/', (req, res) => {
    const {
      resident_id,
      status = 'active',
      position = '',
      skills = [],
      certifications = [],
      availability = [],
      emergency_contact = '',
      blood_type = '',
      medical_conditions = '',
      date_joined = new Date().toISOString().split('T')[0],
      notes = ''
    } = req.body;

    console.log('Adding CFAG member:', req.body);

    // Validate required fields
    if (!resident_id) {
      return res.status(400).json({ 
        success: false,
        error: 'Resident ID is required' 
      });
    }

    // Validate status
    const validStatuses = ['active', 'inactive', 'suspended'];
    if (status && !validStatuses.includes(status)) {
      return res.status(400).json({ 
        success: false,
        error: 'Invalid status value' 
      });
    }

    // Check if resident exists
    const checkResidentQuery = `SELECT * FROM residents WHERE resident_id = ?`;
    db.query(checkResidentQuery, [resident_id], (err, residentResult) => {
      if (err) {
        console.error('Error checking resident:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Database error checking resident' 
        });
      }

      if (residentResult.length === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Resident not found' 
        });
      }

      // Check if resident is already a CFAG member
      const checkExistingQuery = `SELECT * FROM cfag_members WHERE resident_id = ?`;
      db.query(checkExistingQuery, [resident_id], (err, existingResult) => {
        if (err) {
          console.error('Error checking existing CFAG member:', err);
          return res.status(500).json({ 
            success: false,
            error: 'Database error checking existing member' 
          });
        }

        if (existingResult.length > 0) {
          return res.status(409).json({ 
            success: false,
            error: 'Resident is already a CFAG member' 
          });
        }

        // Insert query
        const insertQuery = `
          INSERT INTO cfag_members (
            resident_id, status, position, skills, certifications, 
            availability, emergency_contact, blood_type, medical_conditions, 
            date_joined, notes
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `;

        const values = [
          resident_id,
          status,
          position,
          JSON.stringify(skills),
          JSON.stringify(certifications),
          JSON.stringify(availability),
          emergency_contact,
          blood_type,
          medical_conditions,
          date_joined,
          notes
        ];

        db.query(insertQuery, values, (err, result) => {
          if (err) {
            console.error('Error adding CFAG member:', err);
            return res.status(500).json({ 
              success: false,
              error: 'Failed to add CFAG member',
              sqlMessage: err.sqlMessage
            });
          }

          // Get the newly added member with basic info
          getCFAGMemberBasic(result.insertId, db, (err, newMember) => {
            if (err) {
              console.error('Error fetching new CFAG member:', err);
              // Still return success but without full data
              return res.status(201).json({
                success: true,
                message: 'CFAG member added successfully!',
                id: result.insertId,
                warning: 'Added successfully but could not fetch details'
              });
            }

            // Get resident info if needed
            if (newMember) {
              const residentQuery = `SELECT * FROM residents WHERE resident_id = ?`;
              db.query(residentQuery, [newMember.resident_id], (residentErr, residentResult) => {
                if (!residentErr && residentResult.length > 0) {
                  const resident = residentResult[0];
                  newMember.first_name = resident.first_name;
                  newMember.last_name = resident.last_name;
                  newMember.age = resident.age;
                  newMember.birthdate = resident.birthdate;
                  newMember.zone = resident.zone;
                  newMember.contact = resident.contact;
                  newMember.gender = resident.gender;
                  newMember.email = resident.email;
                  newMember.is_pwd = resident.is_pwd;
                }
                
                res.status(201).json({
                  success: true,
                  message: 'CFAG member added successfully!',
                  data: newMember
                });
              });
            } else {
              res.status(201).json({
                success: true,
                message: 'CFAG member added successfully!',
                id: result.insertId
              });
            }
          });
        });
      });
    });
  });

  // PUT - Update CFAG member (FIXED VERSION)
  router.put('/:id', (req, res) => {
    const { id } = req.params;
    const updateFields = req.body;

    console.log('Updating CFAG member ID:', id);
    console.log('Update data:', updateFields);

    // Validate status if provided
    if (updateFields.status) {
      const validStatuses = ['active', 'inactive', 'suspended'];
      if (!validStatuses.includes(updateFields.status)) {
        return res.status(400).json({ 
          success: false,
          error: 'Invalid status value' 
        });
      }
    }

    // Build dynamic update query
    const fieldsToUpdate = [];
    const values = [];

    // List of allowed fields
    const allowedFields = [
      'status', 'position', 'skills', 'certifications', 'availability',
      'emergency_contact', 'blood_type', 'medical_conditions', 
      'date_joined', 'notes'
    ];

    allowedFields.forEach(field => {
      if (updateFields[field] !== undefined) {
        if (['skills', 'certifications', 'availability'].includes(field)) {
          fieldsToUpdate.push(`${field} = ?`);
          values.push(JSON.stringify(updateFields[field]));
        } else {
          fieldsToUpdate.push(`${field} = ?`);
          values.push(updateFields[field]);
        }
      }
    });

    if (fieldsToUpdate.length === 0) {
      return res.status(400).json({ 
        success: false,
        error: 'No fields to update' 
      });
    }

    // Add updated_at timestamp
    fieldsToUpdate.push('updated_at = CURRENT_TIMESTAMP');
    
    values.push(id);

    const updateQuery = `
      UPDATE cfag_members 
      SET ${fieldsToUpdate.join(', ')}
      WHERE id = ?
    `;

    console.log('Update query:', updateQuery);
    console.log('Update values:', values);

    db.query(updateQuery, values, (err, result) => {
      if (err) {
        console.error('Error updating CFAG member:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to update CFAG member',
          sqlMessage: err.sqlMessage,
          sqlState: err.sqlState
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'CFAG member not found' 
        });
      }

      console.log('Update successful, affected rows:', result.affectedRows);

      // Try to get updated member with simplified approach
      const getUpdatedQuery = `
        SELECT cfag_members.* FROM cfag_members WHERE id = ?
      `;
      
      db.query(getUpdatedQuery, [id], (fetchErr, fetchResult) => {
        if (fetchErr || fetchResult.length === 0) {
          console.warn('Could not fetch updated member, but update was successful');
          // Update was successful even if we can't fetch the data
          return res.json({
            success: true,
            message: 'CFAG member updated successfully!',
            id: id,
            affectedRows: result.affectedRows
          });
        }

        let updatedMember = fetchResult[0];
        
        // Parse JSON fields
        updatedMember.skills = parseJSONField(updatedMember.skills, []);
        updatedMember.certifications = parseJSONField(updatedMember.certifications, []);
        updatedMember.availability = parseJSONField(updatedMember.availability, []);
        
        // Get resident info separately if needed
        const residentQuery = `SELECT * FROM residents WHERE resident_id = ?`;
        db.query(residentQuery, [updatedMember.resident_id], (residentErr, residentResult) => {
          if (!residentErr && residentResult.length > 0) {
            const resident = residentResult[0];
            updatedMember.first_name = resident.first_name || '';
            updatedMember.last_name = resident.last_name || '';
            updatedMember.age = resident.age;
            updatedMember.birthdate = resident.birthdate;
            updatedMember.zone = resident.zone;
            updatedMember.contact = resident.contact;
            updatedMember.gender = resident.gender;
            updatedMember.email = resident.email;
            updatedMember.is_pwd = resident.is_pwd;
          }
          
          res.json({
            success: true,
            message: 'CFAG member updated successfully!',
            data: updatedMember
          });
        });
      });
    });
  });

  // DELETE - Remove CFAG member
  router.delete('/:id', (req, res) => {
    const { id } = req.params;

    // First check if member exists
    const checkQuery = `SELECT * FROM cfag_members WHERE id = ?`;
    
    db.query(checkQuery, [id], (err, result) => {
      if (err) {
        console.error('Error checking CFAG member:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Database error' 
        });
      }

      if (result.length === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'CFAG member not found' 
        });
      }

      const deleteQuery = `DELETE FROM cfag_members WHERE id = ?`;

      db.query(deleteQuery, [id], (err, deleteResult) => {
        if (err) {
          console.error('Error deleting CFAG member:', err);
          return res.status(500).json({ 
            success: false,
            error: 'Failed to delete CFAG member',
            sqlMessage: err.sqlMessage
          });
        }

        res.json({
          success: true,
          message: 'CFAG member removed successfully!',
          deletedId: id
        });
      });
    });
  });

  // GET - Get CFAG member by ID
  router.get('/:id', (req, res) => {
    const { id } = req.params;

    getCFAGMemberById(id, db, (err, member) => {
      if (err) {
        console.error('Error fetching CFAG member:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to fetch CFAG member'
        });
      }

      if (!member) {
        return res.status(404).json({ 
          success: false,
          error: 'CFAG member not found' 
        });
      }

      res.json({
        success: true,
        data: member
      });
    });
  });

  // GET - Get CFAG member by resident ID
  router.get('/resident/:residentId', (req, res) => {
    const { residentId } = req.params;

    const query = `
      SELECT 
        cfag_members.*,
        residents.first_name,
        residents.last_name,
        residents.age,
        residents.birthdate,
        residents.zone,
        residents.contact,
        residents.gender,
        residents.email,
        residents.is_pwd,
        residents.is_active AS resident_is_active
      FROM cfag_members
      LEFT JOIN residents ON cfag_members.resident_id = residents.resident_id
      WHERE cfag_members.resident_id = ?
    `;

    db.query(query, [residentId], (err, result) => {
      if (err) {
        console.error('Error fetching CFAG member by resident ID:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to fetch CFAG member'
        });
      }

      if (result.length === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'CFAG member not found for this resident' 
        });
      }

      const member = result[0];
      
      // Parse JSON fields
      member.skills = parseJSONField(member.skills, []);
      member.certifications = parseJSONField(member.certifications, []);
      member.availability = parseJSONField(member.availability, []);

      res.json({
        success: true,
        data: member
      });
    });
  });

  // PUT - Update CFAG member status only
  router.put('/status/:id', (req, res) => {
    const { id } = req.params;
    const { status } = req.body;

    // Validate status
    const validStatuses = ['active', 'inactive', 'suspended'];
    if (!status || !validStatuses.includes(status)) {
      return res.status(400).json({ 
        success: false,
        error: 'Valid status is required (active, inactive, or suspended)' 
      });
    }

    const updateQuery = `UPDATE cfag_members SET status = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?`;

    db.query(updateQuery, [status, id], (err, result) => {
      if (err) {
        console.error('Error updating CFAG member status:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to update CFAG member status',
          sqlMessage: err.sqlMessage
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'CFAG member not found' 
        });
      }

      res.json({
        success: true,
        message: `CFAG member status updated to ${status} successfully!`
      });
    });
  });

  // NEW: GET endpoint for dashboard statistics
  router.get('/dashboard/stats', (req, res) => {
    const statsQuery = `
      SELECT 
        COUNT(*) as total_members,
        SUM(CASE WHEN status = 'active' THEN 1 ELSE 0 END) as active_members,
        SUM(CASE WHEN status = 'inactive' THEN 1 ELSE 0 END) as inactive_members,
        SUM(CASE WHEN status = 'suspended' THEN 1 ELSE 0 END) as suspended_members
      FROM cfag_members
    `;

    db.query(statsQuery, (err, result) => {
      if (err) {
        console.error('Error fetching CFAG stats:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Failed to fetch CFAG statistics',
          message: err.message 
        });
      }

      const stats = result[0];
      res.json({
        success: true,
        data: {
          total_members: stats.total_members || 0,
          active_members: stats.active_members || 0,
          inactive_members: stats.inactive_members || 0,
          suspended_members: stats.suspended_members || 0
        }
      });
    });
  });

  return router;
};