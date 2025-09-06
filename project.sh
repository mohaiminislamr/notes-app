#!/bin/bash
path="/home/agent/docker/prcatice1/two-tier-flask-app/myproject"

mkdir -p $path/app
mkdir -p $path/app/models
cat > $path/app/models/note.js <<EOL
const { DataTypes } = require('sequelize');

module.exports = (sequelize) => {
  const Note = sequelize.define('Note', {
    title: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    content: {
      type: DataTypes.TEXT,
    },
  });

  return Note;
};
EOL

mkdir -p $path/app/routes
cat > $path/app/routes/notes.js <<EOL
const express = require('express');
const router = express.Router();
const { Note } = require('../models');

// Create Note
router.post('/', async (req, res) => {
  const { title, content } = req.body;
  try {
    const note = await Note.create({ title, content });
    res.status(201).json(note);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Get All Notes
router.get('/', async (req, res) => {
  try {
    const notes = await Note.findAll();
    res.json(notes);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;
EOL
cat > $path/app/app.js <<EOL
cat > $path/app/app.js <<EOL
const express = require('express');
const app = express();
const notesRoutes = require('./routes/notes');
const db = require('./models');

app.use(express.json());
app.use('/notes', notesRoutes);

const PORT = 3000;

db.sequelize.sync().then(() => {
  app.listen(PORT, () => {
    console.log(\`Server running on http://localhost:\${PORT}\`);
  });
});
EOL

touch $path/.env
touch $path/Dockerfile
touch $path/docker-compose.yml
cat > $path/package.json <<EOL
{
  "name": "notes-app",
  "version": "1.0.0",
  "main": "app/app.js",
  "scripts": {
    "start": "node app/app.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "mysql2": "^3.6.0",
    "sequelize": "^6.35.0"
  }
}
EOL


cat > $path/app/models/index.js <<EOL
const { Sequelize } = require('sequelize');
const NoteModel = require('./note');

const sequelize = new Sequelize(
  process.env.DB_NAME,
  process.env.DB_USER,
  process.env.DB_PASS,
  {
    host: process.env.DB_HOST,
    dialect: 'mysql',
  }
);

const Note = NoteModel(sequelize);

module.exports = {
  sequelize,
  Note,
};
EOL
