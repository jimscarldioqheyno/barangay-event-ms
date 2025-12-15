const express = require('express');
const mysql = require('mysql');
const cors = require('cors');
const bodyParser = require('body-parser');

const app = express();
app.use(cors());
app.use(bodyParser.json());

// MySQL connection
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: '',
  database: 'bems_db'
});

db.connect(err => {
  if (err) {
    console.log('Database connection failed:', err);
  } else {
    console.log('Connected to MySQL');
  }
});

// Routes
const searchRoutes = require('./routes/search')(db);
app.use('/search', searchRoutes);

const residentRoutes = require('./routes/residents')(db);
app.use('/residents', residentRoutes);

const leaderRoutes = require('./routes/leaders')(db);
app.use('/leaders', leaderRoutes);

const leadersRoutes = require('./routes/leaders');
app.use('/leaders', leadersRoutes(db));

const zoneEventsRoutes = require('./routes/zone-events');
app.use('/zone-events', zoneEventsRoutes(db));

// FIXED: Changed from '/cfags' to '/cfag'
const cfagRoutes = require('./routes/cfag')(db);
app.use('/cfag', cfagRoutes);  // <-- FIXED HERE

const eventRoutes = require('./routes/events')(db);
app.use('/events', eventRoutes);

const participantsRoutes = require('./routes/event_participants')(db);
app.use('/participants', participantsRoutes);

const dashboardRoutes = require('./routes/dashboard')(db);
app.use('/dashboard', dashboardRoutes);

const venueRoutes = require('./routes/venues')(db);
app.use('/venues', venueRoutes);

const PORT = 3001;
app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});