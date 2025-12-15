// backend/routes/venues.js
module.exports = (db) => {
    const express = require('express');
    const router = express.Router();

    // GET all venues
    router.get('/', (req, res) => {
        const { search = '', page = 1, limit = 20 } = req.query;
        const offset = (page - 1) * limit;
        const searchTerm = `%${search}%`;
        
        // Get venues with event count
        const query = `
            SELECT 
                v.*,
                COUNT(e.event_id) as event_count,
                MAX(e.event_date) as last_event_date
            FROM venues v
            LEFT JOIN events e ON v.venue_id = e.venue_id
            WHERE v.venue_name LIKE ? OR v.venue_address LIKE ?
            GROUP BY v.venue_id
            ORDER BY v.venue_name
            LIMIT ? OFFSET ?
        `;
        
        db.query(query, [searchTerm, searchTerm, parseInt(limit), parseInt(offset)], (err, venues) => {
            if (err) {
                console.error('Error fetching venues:', err);
                return res.status(500).json({ 
                    success: false, 
                    error: 'Failed to fetch venues' 
                });
            }
            
            // Get total count for pagination
            db.query(
                'SELECT COUNT(*) as total FROM venues WHERE venue_name LIKE ? OR venue_address LIKE ?',
                [searchTerm, searchTerm],
                (countErr, countResult) => {
                    if (countErr) {
                        console.error('Error counting venues:', countErr);
                        return res.status(500).json({ 
                            success: false, 
                            error: 'Failed to count venues' 
                        });
                    }
                    
                    res.json({
                        success: true,
                        data: venues,
                        pagination: {
                            page: parseInt(page),
                            limit: parseInt(limit),
                            total: countResult[0].total,
                            pages: Math.ceil(countResult[0].total / limit)
                        }
                    });
                }
            );
        });
    });

    // GET single venue
    router.get('/:id', (req, res) => {
        const { id } = req.params;
        
        db.query('SELECT * FROM venues WHERE venue_id = ?', [id], (err, results) => {
            if (err) {
                console.error('Error fetching venue:', err);
                return res.status(500).json({ 
                    success: false, 
                    error: 'Failed to fetch venue' 
                });
            }
            
            if (results.length === 0) {
                return res.status(404).json({ 
                    success: false, 
                    error: 'Venue not found' 
                });
            }
            
            res.json({
                success: true,
                data: results[0]
            });
        });
    });

    // POST create venue
    router.post('/', (req, res) => {
        const { venue_name, venue_address } = req.body;
        
        if (!venue_name || venue_name.trim() === '') {
            return res.status(400).json({ 
                success: false, 
                error: 'Venue name is required' 
            });
        }
        
        const query = 'INSERT INTO venues (venue_name, venue_address) VALUES (?, ?)';
        
        db.query(query, [venue_name.trim(), venue_address || null], (err, result) => {
            if (err) {
                console.error('Error creating venue:', err);
                return res.status(500).json({ 
                    success: false, 
                    error: 'Failed to create venue' 
                });
            }
            
            res.json({
                success: true,
                message: 'Venue created successfully',
                venue_id: result.insertId
            });
        });
    });

    // PUT update venue
    router.put('/:id', (req, res) => {
        const { id } = req.params;
        const { venue_name, venue_address } = req.body;
        
        if (!venue_name || venue_name.trim() === '') {
            return res.status(400).json({ 
                success: false, 
                error: 'Venue name is required' 
            });
        }
        
        const query = 'UPDATE venues SET venue_name = ?, venue_address = ? WHERE venue_id = ?';
        
        db.query(query, [venue_name.trim(), venue_address || null, id], (err, result) => {
            if (err) {
                console.error('Error updating venue:', err);
                return res.status(500).json({ 
                    success: false, 
                    error: 'Failed to update venue' 
                });
            }
            
            if (result.affectedRows === 0) {
                return res.status(404).json({ 
                    success: false, 
                    error: 'Venue not found' 
                });
            }
            
            res.json({
                success: true,
                message: 'Venue updated successfully'
            });
        });
    });

    // DELETE venue
    router.delete('/:id', (req, res) => {
        const { id } = req.params;
        
        // First check if venue is used in events
        db.query('SELECT COUNT(*) as count FROM events WHERE venue_id = ?', [id], (checkErr, checkResult) => {
            if (checkErr) {
                console.error('Error checking venue usage:', checkErr);
                return res.status(500).json({ 
                    success: false, 
                    error: 'Failed to check venue usage' 
                });
            }
            
            if (checkResult[0].count > 0) {
                return res.status(400).json({ 
                    success: false, 
                    error: 'Cannot delete venue. It is being used by events.' 
                });
            }
            
            // If not used, delete the venue
            db.query('DELETE FROM venues WHERE venue_id = ?', [id], (deleteErr, deleteResult) => {
                if (deleteErr) {
                    console.error('Error deleting venue:', deleteErr);
                    return res.status(500).json({ 
                        success: false, 
                        error: 'Failed to delete venue' 
                    });
                }
                
                if (deleteResult.affectedRows === 0) {
                    return res.status(404).json({ 
                        success: false, 
                        error: 'Venue not found' 
                    });
                }
                
                res.json({
                    success: true,
                    message: 'Venue deleted successfully'
                });
            });
        });
    });

    // GET venues for dropdown (simple list)
    router.get('/dropdown/list', (req, res) => {
        const query = 'SELECT venue_id, venue_name FROM venues ORDER BY venue_name';
        
        db.query(query, (err, results) => {
            if (err) {
                console.error('Error fetching venue dropdown:', err);
                return res.status(500).json({ 
                    success: false, 
                    error: 'Failed to fetch venues' 
                });
            }
            
            res.json({
                success: true,
                data: results
            });
        });
    });

    return router;
};