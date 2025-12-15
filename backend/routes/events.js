// backend/routes/events.js
const express = require('express');
const router = express.Router();

module.exports = (db) => {
  // GET all events with venues and programs (UPDATED VERSION)
  router.get('/', (req, res) => {
    const search = req.query.search || '';
    const year = req.query.year;
    const venue_id = req.query.venue_id;
    const searchTerm = `%${search}%`;

    let query = `
      SELECT 
        events.event_id, 
        events.event_name, 
        events.event_date,
        events.venue_id,
        venues.venue_name,
        venues.venue_address,
        event_program.program_id,
        event_program.program
      FROM events
      LEFT JOIN venues ON events.venue_id = venues.venue_id
      LEFT JOIN event_program ON events.event_id = event_program.event_id
      WHERE event_name LIKE ?
    `;
    
    const params = [searchTerm];
    
    if (year) {
      query += ` AND YEAR(event_date) = ?`;
      params.push(year);
    }
    
    if (venue_id) {
      query += ` AND events.venue_id = ?`;
      params.push(venue_id);
    }
    
    query += ` ORDER BY COALESCE(event_date, '1900-01-01') DESC, event_name ASC`;

    db.query(query, params, (err, results) => {
      if (err) {
        console.error('Error fetching events:', err);
        return res.status(500).json({ error: err });
      }

      // Group by event_id to combine programs
      const grouped = results.reduce((acc, row) => {
        const existing = acc.find(e => e.event_id === row.event_id);
        if (existing) {
          if (row.program) {
            existing.programs.push(row.program);
            // Also store program_id mapping
            if (!existing.programs_with_ids) {
              existing.programs_with_ids = [];
            }
            existing.programs_with_ids.push({
              program_id: row.program_id,
              program: row.program
            });
          }
        } else {
          acc.push({
            event_id: row.event_id,  
            event_name: row.event_name,
            event_date: row.event_date,
            venue_id: row.venue_id,
            venue_name: row.venue_name || null,
            venue_address: row.venue_address || null,
            programs: row.program ? [row.program] : [],
            programs_with_ids: row.program ? [{
              program_id: row.program_id,
              program: row.program
            }] : []
          });
        }
        return acc;
      }, []);

      res.json({ 
        success: true,
        data: grouped 
      });
    });
  });

  // GET events with participants (with venue info)
  router.get('/with-participants', (req, res) => {
    const year = req.query.year;
    const venue_id = req.query.venue_id;
    
    let query = `
      SELECT 
        e.event_id,
        e.event_name,
        e.event_date,
        e.venue_id,
        v.venue_name,
        v.venue_address,
        COUNT(DISTINCT ep.program_id) as program_count,
        COUNT(DISTINCT ep2.event_participation_id) as participant_count
      FROM events e
      LEFT JOIN venues v ON e.venue_id = v.venue_id
      LEFT JOIN event_program ep ON e.event_id = ep.event_id
      LEFT JOIN event_participations ep2 ON e.event_id = ep2.event_id
      WHERE 1=1
    `;
    
    const params = [];
    
    if (year) {
      query += ` AND YEAR(e.event_date) = ?`;
      params.push(year);
    }
    
    if (venue_id) {
      query += ` AND e.venue_id = ?`;
      params.push(venue_id);
    }
    
    query += ` GROUP BY e.event_id, e.event_name, e.event_date, e.venue_id, v.venue_name, v.venue_address
      ORDER BY COALESCE(e.event_date, '1900-01-01') DESC, e.event_name ASC`;

    db.query(query, params, (err, events) => {
      if (err) {
        console.error('Error fetching events:', err);
        return res.status(500).json({ 
          success: false,
          error: err.message 
        });
      }

      // Get event IDs for fetching programs
      const eventIds = events.map(e => e.event_id);
      if (eventIds.length === 0) {
        return res.json({ 
          success: true,
          data: [] 
        });
      }

      // Fetch programs for each event
      const programsQuery = `
        SELECT event_id, program_id, program
        FROM event_program
        WHERE event_id IN (?)
        ORDER BY event_id, program
      `;

      db.query(programsQuery, [eventIds], (programsErr, programs) => {
        if (programsErr) {
          console.error('Error fetching programs:', programsErr);
          return res.status(500).json({ 
            success: false,
            error: programsErr.message 
          });
        }

        // Group programs by event_id
        const programsByEvent = programs.reduce((acc, p) => {
          if (!acc[p.event_id]) {
            acc[p.event_id] = [];
          }
          acc[p.event_id].push({
            program_id: p.program_id,
            program: p.program
          });
          return acc;
        }, {});

        // Fetch participants for each event
        const participantsQuery = `
          SELECT 
            ep.event_id,
            ep.event_participation_id,
            r.resident_id,
            r.first_name,
            r.last_name,
            r.age,
            r.gender,
            r.zone,
            r.contact,
            ep2.program
          FROM event_participations ep
          JOIN residents r ON ep.resident_id = r.resident_id
          LEFT JOIN event_program ep2 ON ep.program_id = ep2.program_id
          WHERE ep.event_id IN (?)
          ORDER BY ep.event_id, r.last_name, r.first_name
        `;

        db.query(participantsQuery, [eventIds], (participantsErr, participants) => {
          if (participantsErr) {
            console.error('Error fetching participants:', participantsErr);
            return res.status(500).json({ 
              success: false,
              error: participantsErr.message 
            });
          }

          // Group participants by event_id
          const participantsByEvent = participants.reduce((acc, p) => {
            if (!acc[p.event_id]) {
              acc[p.event_id] = [];
            }
            acc[p.event_id].push({
              event_participation_id: p.event_participation_id,
              resident_id: p.resident_id,
              first_name: p.first_name,
              last_name: p.last_name,
              age: p.age,
              gender: p.gender,
              zone: p.zone,
              contact: p.contact,
              program: p.program
            });
            return acc;
          }, {});

          // Combine events with their participants and programs
          const eventsWithParticipants = events.map(event => ({
            event_id: event.event_id,
            event_name: event.event_name,
            event_date: event.event_date,
            venue_id: event.venue_id,
            venue_name: event.venue_name,
            venue_address: event.venue_address,
            program_count: event.program_count || 0,
            participant_count: event.participant_count || 0,
            programs: (programsByEvent[event.event_id] || []).map(p => p.program),
            programs_with_ids: programsByEvent[event.event_id] || [],
            participants: participantsByEvent[event.event_id] || []
          }));

          res.json({ 
            success: true,
            data: eventsWithParticipants 
          });
        });
      });
    });
  });

  // GET single event details with programs (UPDATED VERSION)
  router.get('/:id', (req, res) => {
    const { id } = req.params;

    // First get event details with venue info
    const eventQuery = `
      SELECT 
        e.*,
        v.venue_name,
        v.venue_address
      FROM events e
      LEFT JOIN venues v ON e.venue_id = v.venue_id
      WHERE e.event_id = ?
    `;

    db.query(eventQuery, [id], (eventErr, eventResults) => {
      if (eventErr) {
        console.error('Error fetching event:', eventErr);
        return res.status(500).json({ 
          success: false,
          error: eventErr.message 
        });
      }

      if (eventResults.length === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Event not found' 
        });
      }

      // Get programs for this event
      const programsQuery = `
        SELECT program_id, program
        FROM event_program
        WHERE event_id = ?
        ORDER BY program
      `;

      db.query(programsQuery, [id], (programsErr, programs) => {
        if (programsErr) {
          console.error('Error fetching programs:', programsErr);
          return res.status(500).json({ 
            success: false,
            error: programsErr.message 
          });
        }

        const eventData = {
          ...eventResults[0],
          programs: programs.map(p => p.program), // Array of program names
          programs_with_ids: programs // Array of objects with program_id and program
        };

        res.json({
          success: true,
          data: eventData
        });
      });
    });
  });

  // GET programs for a specific event
  router.get('/:id/programs', (req, res) => {
    const { id } = req.params;

    const query = `
      SELECT program_id, program 
      FROM event_program 
      WHERE event_id = ? 
      ORDER BY program
    `;

    db.query(query, [id], (err, results) => {
      if (err) {
        console.error('Error fetching event programs:', err);
        return res.status(500).json({ 
          success: false,
          error: err.message 
        });
      }

      res.json({
        success: true,
        data: results
      });
    });
  });

  // POST create new event with venue and programs
  router.post('/', (req, res) => {
    const { event_name, programs, event_date, venue_id } = req.body;

    // Validation
    if (!event_name) {
      return res.status(400).json({ 
        success: false,
        error: 'Event name is required.' 
      });
    }

    if (!event_date) {
      return res.status(400).json({ 
        success: false,
        error: 'Event date is required.' 
      });
    }

    if (!Array.isArray(programs) || programs.length === 0) {
      return res.status(400).json({ 
        success: false,
        error: 'At least one program is required.' 
      });
    }

    // Check if venue exists if provided
    if (venue_id) {
      db.query('SELECT venue_id FROM venues WHERE venue_id = ?', [venue_id], (venueErr, venueResults) => {
        if (venueErr) {
          console.error('Error checking venue:', venueErr);
          return res.status(500).json({ 
            success: false,
            error: 'Error checking venue' 
          });
        }
        
        if (venueResults.length === 0) {
          return res.status(400).json({ 
            success: false,
            error: 'Selected venue does not exist' 
          });
        }
        
        // Continue with event creation
        createEvent();
      });
    } else {
      // No venue specified, just create event
      createEvent();
    }

    function createEvent() {
      const insertEventQuery = `INSERT INTO events (event_name, event_date, venue_id) VALUES (?, ?, ?)`;

      db.query(insertEventQuery, [event_name, event_date, venue_id || null], (err, eventResult) => {
        if (err) {
          console.error('Error inserting event:', err);
          
          // If event_date column doesn't exist, try to add it
          if (err.code === 'ER_BAD_FIELD_ERROR' && err.sqlMessage.includes('event_date')) {
            db.query(`ALTER TABLE events ADD COLUMN event_date DATE`, (alterErr) => {
              if (alterErr) {
                console.error('Error adding date column:', alterErr);
                return res.status(500).json({ 
                  success: false,
                  error: 'Error adding date column.' 
                });
              }
              
              // Retry the insert
              db.query(insertEventQuery, [event_name, event_date, venue_id || null], (retryErr, retryResult) => {
                if (retryErr) {
                  console.error('Error inserting event after alter:', retryErr);
                  return res.status(500).json({ 
                    success: false,
                    error: 'Error inserting event.' 
                  });
                }
                
                const eventId = retryResult.insertId;
                insertPrograms(eventId);
              });
            });
            return;
          }
          
          // If venue_id column doesn't exist
          if (err.code === 'ER_BAD_FIELD_ERROR' && err.sqlMessage.includes('venue_id')) {
            db.query(`ALTER TABLE events ADD COLUMN venue_id INT`, (alterErr) => {
              if (alterErr) {
                console.error('Error adding venue_id column:', alterErr);
                return res.status(500).json({ 
                  success: false,
                  error: 'Error adding venue_id column.' 
                });
              }
              
              // Retry with just event_name and event_date
              db.query('INSERT INTO events (event_name, event_date) VALUES (?, ?)', 
                [event_name, event_date], 
                (retryErr, retryResult) => {
                  if (retryErr) {
                    console.error('Error inserting event after venue alter:', retryErr);
                    return res.status(500).json({ 
                      success: false,
                      error: 'Error inserting event.' 
                    });
                  }
                  
                  const eventId = retryResult.insertId;
                  insertPrograms(eventId);
                }
              );
            });
            return;
          }
          
          return res.status(500).json({ 
            success: false,
            error: 'Error inserting event.' 
          });
        }

        const eventId = eventResult.insertId;
        insertPrograms(eventId);
      });
    }

    function insertPrograms(eventId) {
      const programValues = programs.map(p => [eventId, p]);
      const insertProgramsQuery = `INSERT INTO event_program (event_id, program) VALUES ?`;

      db.query(insertProgramsQuery, [programValues], (progErr, progResult) => {
        if (progErr) {
          console.error('Error inserting programs:', progErr);
          return res.status(500).json({ 
            success: false,
            error: 'Error inserting programs.' 
          });
        }

        res.json({ 
          success: true,
          message: 'Event and programs added successfully.',
          event_id: eventId
        });
      });
    }
  });

  // PUT update event
  router.put('/:id', (req, res) => {
    const { id } = req.params;
    const { event_name, event_date, venue_id, programs } = req.body;

    // Validation
    if (!event_name) {
      return res.status(400).json({ 
        success: false,
        error: 'Event name is required.' 
      });
    }

    if (!event_date) {
      return res.status(400).json({ 
        success: false,
        error: 'Event date is required.' 
      });
    }

    // Start transaction
    db.beginTransaction((transactionErr) => {
      if (transactionErr) {
        console.error('Error starting transaction:', transactionErr);
        return res.status(500).json({ 
          success: false,
          error: 'Error updating event.' 
        });
      }

      // Update event
      const updateEventQuery = `UPDATE events SET event_name = ?, event_date = ?, venue_id = ? WHERE event_id = ?`;
      
      db.query(updateEventQuery, [event_name, event_date, venue_id || null, id], (updateErr, updateResult) => {
        if (updateErr) {
          console.error('Error updating event:', updateErr);
          return db.rollback(() => {
            res.status(500).json({ 
              success: false,
              error: 'Error updating event.' 
            });
          });
        }

        if (updateResult.affectedRows === 0) {
          return db.rollback(() => {
            res.status(404).json({ 
              success: false,
              error: 'Event not found.' 
            });
          });
        }

        // Delete existing programs if programs array is provided
        if (programs) {
          const deleteProgramsQuery = `DELETE FROM event_program WHERE event_id = ?`;
          
          db.query(deleteProgramsQuery, [id], (deleteErr) => {
            if (deleteErr) {
              console.error('Error deleting programs:', deleteErr);
              return db.rollback(() => {
                res.status(500).json({ 
                  success: false,
                  error: 'Error updating programs.' 
                });
              });
            }

            // Insert new programs if provided and not empty
            if (Array.isArray(programs) && programs.length > 0) {
              const programValues = programs.map(p => [id, p]);
              const insertProgramsQuery = `INSERT INTO event_program (event_id, program) VALUES ?`;
              
              db.query(insertProgramsQuery, [programValues], (insertErr) => {
                if (insertErr) {
                  console.error('Error inserting programs:', insertErr);
                  return db.rollback(() => {
                    res.status(500).json({ 
                      success: false,
                      error: 'Error updating programs.' 
                    });
                  });
                }

                // Commit transaction
                db.commit((commitErr) => {
                  if (commitErr) {
                    console.error('Error committing transaction:', commitErr);
                    return db.rollback(() => {
                      res.status(500).json({ 
                        success: false,
                        error: 'Error updating event.' 
                      });
                    });
                  }

                  res.json({ 
                    success: true,
                    message: 'Event updated successfully.' 
                  });
                });
              });
            } else {
              // Commit transaction (no programs to insert)
              db.commit((commitErr) => {
                if (commitErr) {
                  console.error('Error committing transaction:', commitErr);
                  return db.rollback(() => {
                    res.status(500).json({ 
                      success: false,
                      error: 'Error updating event.' 
                    });
                  });
                }

                res.json({ 
                  success: true,
                  message: 'Event updated successfully.' 
                });
              });
            }
          });
        } else {
          // No programs to update, just commit
          db.commit((commitErr) => {
            if (commitErr) {
              console.error('Error committing transaction:', commitErr);
              return db.rollback(() => {
                res.status(500).json({ 
                  success: false,
                  error: 'Error updating event.' 
                });
              });
            }

            res.json({ 
              success: true,
              message: 'Event updated successfully.' 
            });
          });
        }
      });
    });
  });

  // DELETE event
  router.delete('/:id', (req, res) => {
    const { id } = req.params;

    // Start transaction
    db.beginTransaction((transactionErr) => {
      if (transactionErr) {
        console.error('Error starting transaction:', transactionErr);
        return res.status(500).json({ 
          success: false,
          error: 'Error deleting event.' 
        });
      }

      // First delete all related programs
      const deleteProgramsQuery = `DELETE FROM event_program WHERE event_id = ?`;
      
      db.query(deleteProgramsQuery, [id], (progErr) => {
        if (progErr) {
          console.error('Error deleting event programs:', progErr);
          return db.rollback(() => {
            res.status(500).json({ 
              success: false,
              error: 'Error deleting event programs.' 
            });
          });
        }

        // Then delete the event
        const deleteEventQuery = `DELETE FROM events WHERE event_id = ?`;
        
        db.query(deleteEventQuery, [id], (err, result) => {
          if (err) {
            console.error('Error deleting event:', err);
            return db.rollback(() => {
              res.status(500).json({ 
                success: false,
                error: 'Error deleting event.' 
              });
            });
          }

          if (result.affectedRows === 0) {
            return db.rollback(() => {
              res.status(404).json({ 
                success: false,
                error: 'Event not found.' 
              });
            });
          }

          // Commit transaction
          db.commit((commitErr) => {
            if (commitErr) {
              console.error('Error committing transaction:', commitErr);
              return db.rollback(() => {
                res.status(500).json({ 
                  success: false,
                  error: 'Error deleting event.' 
                });
              });
            }

            res.json({ 
              success: true,
              message: 'Event deleted successfully.' 
            });
          });
        });
      });
    });
  });

  // GET events by venue
  router.get('/venue/:venue_id', (req, res) => {
    const { venue_id } = req.params;
    const { year } = req.query;

    let query = `
      SELECT 
        e.event_id,
        e.event_name,
        e.event_date,
        v.venue_name,
        v.venue_address,
        GROUP_CONCAT(DISTINCT ep.program SEPARATOR ', ') as programs
      FROM events e
      LEFT JOIN venues v ON e.venue_id = v.venue_id
      LEFT JOIN event_program ep ON e.event_id = ep.event_id
      WHERE e.venue_id = ?
    `;
    
    const params = [venue_id];
    
    if (year) {
      query += ` AND YEAR(e.event_date) = ?`;
      params.push(year);
    }
    
    query += ` GROUP BY e.event_id
      ORDER BY COALESCE(e.event_date, '1900-01-01') DESC`;

    db.query(query, params, (err, results) => {
      if (err) {
        console.error('Error fetching events by venue:', err);
        return res.status(500).json({ 
          success: false,
          error: err.message 
        });
      }

      // Parse programs string back to array
      const events = results.map(event => ({
        ...event,
        programs: event.programs ? event.programs.split(', ') : []
      }));

      res.json({ 
        success: true,
        data: events 
      });
    });
  });

  return router;
};