const express = require('express');
const router = express.Router();

module.exports = (db) => {
  router.get('/', (req, res) => {
  const search = req.query.search || '';
  const searchTerm = `%${search}%`;

  const query = `
    SELECT resident_id, first_name, last_name, email, zone 
    FROM residents 
    WHERE first_name LIKE ? OR last_name LIKE ?
  `;

  db.query(query, [searchTerm, searchTerm], (err, results) => {
    if (err) return res.status(500).json({ error: err });

    res.json({data: results});
  });
});


  return router;
};
