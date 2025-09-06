cat > /home/agent/docker/prcatice1/two-tier-flask-app/myproject/app/app.js <<EOL
const express = require('express');
const app = express();
const notesRoutes = require('./routes/notes');
const db = require('./models');

app.use(express.json());
app.use('/notes', notesRoutes);

const PORT = 3000;

db.sequelize.sync().then(() => {
  app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
  });
});
