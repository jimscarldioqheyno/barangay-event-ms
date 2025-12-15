// zone-events.js
const express = require('express');
const router = express.Router();

module.exports = (db) => {
  // GET all zone events
  router.get('/', (req, res) => {
    const year = req.query.year;
    let query = `SELECT * FROM zone_events WHERE 1=1`;
    const params = [];
    
    if (year) {
      query += ` AND YEAR(date) = ?`;
      params.push(year);
    }
    
    query += ` ORDER BY date DESC, time DESC`;
    
    db.query(query, params, (err, result) => {
      if (err) {
        console.error('Error fetching zone events:', err);
        // Return empty array if table doesn't exist yet
        return res.json([]);
      }
      
      res.json(result);
    });
  });

  // GET single event by ID
  router.get('/:id', (req, res) => {
    const { id } = req.params;
    
    const query = `SELECT * FROM zone_events WHERE id = ?`;
    
    db.query(query, [id], (err, result) => {
      if (err) {
        console.error('Error fetching event:', err);
        return res.status(500).json({ 
          success: false,
          error: err.sqlMessage || 'Database error' 
        });
      }
      
      if (result.length === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Event not found' 
        });
      }
      
      res.json(result[0]);
    });
  });

  // POST - Create new event
  router.post('/', (req, res) => {
    const {
      title,
      description,
      zone,
      date,
      time,
      location,
      organizer_name,
      status = 'upcoming'
    } = req.body;

    // Validate required fields
    if (!title || !description || !zone || !date || !time || !location) {
      return res.status(400).json({ 
        success: false,
        error: 'Missing required fields' 
      });
    }

    const query = `
      INSERT INTO zone_events (
        title,
        description,
        zone,
        date,
        time,
        location,
        organizer_name,
        status,
        created_at,
        updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `;

    const values = [
      title,
      description,
      zone,
      date,
      time,
      location,
      organizer_name || '',
      status
    ];

    db.query(query, values, (err, result) => {
      if (err) {
        console.error('Create event error:', err);
        
        // If table doesn't exist, create it
        if (err.code === 'ER_NO_SUCH_TABLE') {
          return createEventsTableAndRetry(db, req.body, res);
        }
        
        return res.status(500).json({ 
          success: false,
          error: err.sqlMessage || 'Database error' 
        });
      }

      // Get the newly created event
      const getQuery = `SELECT * FROM zone_events WHERE id = ?`;
      db.query(getQuery, [result.insertId], (err, newEvent) => {
        if (err) {
          console.error('Get new event error:', err);
          return res.status(500).json({ 
            success: false,
            error: err.sqlMessage || 'Database error' 
          });
        }

        res.status(201).json(newEvent[0]);
      });
    });
  });

  // PUT - Update event
  router.put('/:id', (req, res) => {
    const { id } = req.params;
    const {
      title,
      description,
      zone,
      date,
      time,
      location,
      organizer_name,
      status
    } = req.body;

    const query = `
      UPDATE zone_events 
      SET 
        title = ?,
        description = ?,
        zone = ?,
        date = ?,
        time = ?,
        location = ?,
        organizer_name = ?,
        status = ?,
        updated_at = NOW()
      WHERE id = ?
    `;

    const values = [
      title,
      description,
      zone,
      date,
      time,
      location,
      organizer_name || '',
      status,
      id
    ];

    db.query(query, values, (err, result) => {
      if (err) {
        console.error('Update event error:', err);
        return res.status(500).json({ 
          success: false,
          error: err.sqlMessage || 'Database error' 
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Event not found' 
        });
      }

      // Get updated event
      const getQuery = `SELECT * FROM zone_events WHERE id = ?`;
      db.query(getQuery, [id], (err, updatedEvent) => {
        if (err) {
          console.error('Get updated event error:', err);
          return res.status(500).json({ 
            success: false,
            error: err.sqlMessage || 'Database error' 
          });
        }

        res.json(updatedEvent[0]);
      });
    });
  });

  // DELETE - Remove event
  router.delete('/:id', (req, res) => {
    const { id } = req.params;
    
    const query = `DELETE FROM zone_events WHERE id = ?`;
    
    db.query(query, [id], (err, result) => {
      if (err) {
        console.error('Delete event error:', err);
        return res.status(500).json({ 
          success: false,
          error: err.sqlMessage || 'Database error' 
        });
      }

      if (result.affectedRows === 0) {
        return res.status(404).json({ 
          success: false,
          error: 'Event not found' 
        });
      }

      res.json({ 
        success: true,
        message: 'Event deleted successfully!' 
      });
    });
  });

  return router;
};

// Helper function to create events table if it doesn't exist
function createEventsTableAndRetry(db, eventData, res) {
  const createTableQuery = `
    CREATE TABLE IF NOT EXISTS zone_events (
      id INT PRIMARY KEY AUTO_INCREMENT,
      title VARCHAR(255) NOT NULL,
      description TEXT,
      zone VARCHAR(50) NOT NULL,
      date DATE NOT NULL,
      time TIME NOT NULL,
      location VARCHAR(255) NOT NULL,
      organizer_name VARCHAR(100),
      status ENUM('upcoming', 'ongoing', 'completed') DEFAULT 'upcoming',
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
      updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    )
  `;

  db.query(createTableQuery, (err) => {
    if (err) {
      console.error('Create table error:', err);
      return res.status(500).json({ 
        success: false,
        error: 'Failed to create events table' 
      });
    }

    // Retry the insert
    const insertQuery = `
      INSERT INTO zone_events (
        title,
        description,
        zone,
        date,
        time,
        location,
        organizer_name,
        status
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    `;

    const values = [
      eventData.title,
      eventData.description,
      eventData.zone,
      eventData.date,
      eventData.time,
      eventData.location,
      eventData.organizer_name || '',
      eventData.status || 'upcoming'
    ];

    db.query(insertQuery, values, (err, result) => {
      if (err) {
        console.error('Insert after create table error:', err);
        return res.status(500).json({ 
          success: false,
          error: err.sqlMessage || 'Database error' 
        });
      }

      // Get the newly created event
      const getQuery = `SELECT * FROM zone_events WHERE id = ?`;
      db.query(getQuery, [result.insertId], (err, newEvent) => {
        if (err) {
          console.error('Get new event error:', err);
          return res.status(500).json({ 
            success: false,
            error: err.sqlMessage || 'Database error' 
          });
        }

        res.status(201).json(newEvent[0]);
      });
    });
  });
}