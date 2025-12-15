// backend/routes/participants.js
const express = require('express');
const router = express.Router();

module.exports = (db) => {
  // GET all participants with event and program info
  router.get('/', (req, res) => {
    const { 
      resident_id, 
      event_id, 
      program_id,
      search,
      page = 1,
      limit = 100 
    } = req.query;
    const offset = (page - 1) * limit;

    let query = `
      SELECT 
        ep.event_participation_id,
        ep.resident_id,
        ep.event_id,
        ep.program_id,
        ep.date_participated,
        r.first_name,
        r.last_name,
        r.age,
        r.gender,
        r.zone,
        r.contact,
        e.event_name,
        e.event_date,
        ep2.program
      FROM event_participations ep
      JOIN residents r ON ep.resident_id = r.resident_id
      JOIN events e ON ep.event_id = e.event_id
      LEFT JOIN event_program ep2 ON ep.program_id = ep2.program_id
      WHERE 1=1
    `;
    
    const params = [];

    if (resident_id) {
      query += ` AND ep.resident_id = ?`;
      params.push(resident_id);
    }

    if (event_id) {
      query += ` AND ep.event_id = ?`;
      params.push(event_id);
    }

    if (program_id) {
      query += ` AND ep.program_id = ?`;
      params.push(program_id);
    }

    if (search) {
      query += ` AND (
        r.first_name LIKE ? OR 
        r.last_name LIKE ? OR 
        r.zone LIKE ? OR
        e.event_name LIKE ? OR
        ep2.program LIKE ?
      )`;
      const searchTerm = `%${search}%`;
      params.push(searchTerm, searchTerm, searchTerm, searchTerm, searchTerm);
    }

    query += ` ORDER BY ep.date_participated DESC, r.last_name, r.first_name
      LIMIT ? OFFSET ?`;
    
    params.push(parseInt(limit), parseInt(offset));

    db.query(query, params, (err, results) => {
      if (err) {
        console.error('Error fetching participants:', err);
        return res.status(500).json({ 
          success: false,
          error: err.message 
        });
      }

      // Get total count for pagination
      let countQuery = `
        SELECT COUNT(*) as total
        FROM event_participations ep
        JOIN residents r ON ep.resident_id = r.resident_id
        JOIN events e ON ep.event_id = e.event_id
        LEFT JOIN event_program ep2 ON ep.program_id = ep2.program_id
        WHERE 1=1
      `;
      
      const countParams = [];
      
      if (resident_id) {
        countQuery += ` AND ep.resident_id = ?`;
        countParams.push(resident_id);
      }
      
      if (event_id) {
        countQuery += ` AND ep.event_id = ?`;
        countParams.push(event_id);
      }
      
      if (program_id) {
        countQuery += ` AND ep.program_id = ?`;
        countParams.push(program_id);
      }
      
      if (search) {
        countQuery += ` AND (
          r.first_name LIKE ? OR 
          r.last_name LIKE ? OR 
          r.zone LIKE ? OR
          e.event_name LIKE ? OR
          ep2.program LIKE ?
        )`;
        const searchTerm = `%${search}%`;
        countParams.push(searchTerm, searchTerm, searchTerm, searchTerm, searchTerm);
      }

      db.query(countQuery, countParams, (countErr, countResults) => {
        if (countErr) {
          console.error('Error counting participants:', countErr);
          return res.status(500).json({ 
            success: false,
            error: countErr.message 
          });
        }

        const total = countResults[0].total;
        const totalPages = Math.ceil(total / limit);

        res.json({
          success: true,
          data: results,
          pagination: {
            total,
            page: parseInt(page),
            limit: parseInt(limit),
            totalPages
          }
        });
      });
    });
  });

  // POST add new participant
  router.post('/', (req, res) => {
    const { resident_id, event_id, program_id } = req.body;

    // Validation
    if (!resident_id || !event_id || !program_id) {
      return res.status(400).json({ 
        success: false,
        error: 'Resident ID, Event ID, and Program ID are required.' 
      });
    }

    // Check if participant already exists
    const checkQuery = `
      SELECT * FROM event_participations 
      WHERE resident_id = ? AND event_id = ? AND program_id = ?
    `;
    
    db.query(checkQuery, [resident_id, event_id, program_id], (checkErr, checkResults) => {
      if (checkErr) {
        console.error('Error checking participant:', checkErr);
        return res.status(500).json({ 
          success: false,
          error: 'Error checking participant' 
        });
      }

      if (checkResults.length > 0) {
        return res.status(409).json({ 
          success: false,
          error: 'Participant already registered for this program in this event' 
        });
      }

      // Check if program_id belongs to the event
      const programCheckQuery = `
        SELECT * FROM event_program 
        WHERE program_id = ? AND event_id = ?
      `;
      
      db.query(programCheckQuery, [program_id, event_id], (programCheckErr, programCheckResults) => {
        if (programCheckErr) {
          console.error('Error checking program:', programCheckErr);
          return res.status(500).json({ 
            success: false,
            error: 'Error checking program' 
          });
        }

        if (programCheckResults.length === 0) {
          return res.status(400).json({ 
            success: false,
            error: 'Program does not belong to this event' 
          });
        }

        // Insert new participant
        const insertQuery = `
          INSERT INTO event_participations (resident_id, event_id, program_id, date_participated) 
          VALUES (?, ?, ?, NOW())
        `;
        
        db.query(insertQuery, [resident_id, event_id, program_id], (insertErr, insertResult) => {
          if (insertErr) {
            console.error('Error adding participant:', insertErr);
            return res.status(500).json({ 
              success: false,
              error: 'Error adding participant' 
            });
          }

          res.json({ 
            success: true,
            message: 'Participant added successfully',
            data: { 
              event_participation_id: insertResult.insertId,
              resident_id,
              event_id,
              program_id
            }
          });
        });
      });
    });
  });

  // DELETE participant
  router.delete('/:id', (req, res) => {
    const { id } = req.params;

    const query = `DELETE FROM event_participations WHERE event_participation_id = ?`;
    
    db.query(query, [id], (err, result) => {
      if (err) {
        console.error('Error deleting participant:', err);
        return res.status(500).json({ 
          success: false,
          error: 'Error deleting participant' 
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Participant not found' 
        });
      }

      res.json({ 
        success: true,
        message: 'Participant deleted successfully' 
      });
    });
  });

  // PUT update participant (for editing)
  router.put('/:id', (req, res) => {
    const { id } = req.params;
    const { program_id } = req.body;

    if (!program_id) {
      return res.status(400).json({ 
        success: false,
        error: 'Program ID is required.' 
      });
    }

    // Check if new program_id exists
    const programCheckQuery = `
      SELECT * FROM event_participations ep
      JOIN event_program p ON ep.program_id = p.program_id
      WHERE ep.event_participation_id = ?
    `;
    
    db.query(programCheckQuery, [id], (checkErr, checkResults) => {
      if (checkErr) {
        console.error('Error checking participant:', checkErr);
        return res.status(500).json({ 
          success: false,
          error: 'Error checking participant' 
        });
      }

      if (checkResults.length === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Participant not found' 
        });
      }

      const currentRecord = checkResults[0];
      
      // Check if new program belongs to the same event
      const newProgramCheckQuery = `
        SELECT * FROM event_program 
        WHERE program_id = ? AND event_id = ?
      `;
      
      db.query(newProgramCheckQuery, [program_id, currentRecord.event_id], (newCheckErr, newCheckResults) => {
        if (newCheckErr) {
          console.error('Error checking new program:', newCheckErr);
          return res.status(500).json({ 
            success: false,
            error: 'Error checking new program' 
          });
        }

        if (newCheckResults.length === 0) {
          return res.status(400).json({ 
            success: false,
            error: 'New program does not belong to this event' 
          });
        }

        // Check if participant already has this program in this event
        const duplicateCheckQuery = `
          SELECT * FROM event_participations 
          WHERE resident_id = ? AND event_id = ? AND program_id = ?
          AND event_participation_id != ?
        `;
        
        db.query(duplicateCheckQuery, [currentRecord.resident_id, currentRecord.event_id, program_id, id], 
          (duplicateErr, duplicateResults) => {
            if (duplicateErr) {
              console.error('Error checking duplicate:', duplicateErr);
              return res.status(500).json({ 
                success: false,
                error: 'Error checking duplicate' 
              });
            }

            if (duplicateResults.length > 0) {
              return res.status(409).json({ 
                success: false,
                error: 'Participant already registered for this program in this event' 
              });
            }

            // Update participant
            const updateQuery = `
              UPDATE event_participations 
              SET program_id = ?, date_participated = NOW()
              WHERE event_participation_id = ?
            `;
            
            db.query(updateQuery, [program_id, id], (updateErr, updateResult) => {
              if (updateErr) {
                console.error('Error updating participant:', updateErr);
                return res.status(500).json({ 
                  success: false,
                  error: 'Error updating participant' 
                });
              }

              res.json({ 
                success: true,
                message: 'Participant updated successfully'
              });
            });
          }
        );
      });
    });
  });

  return router;
};