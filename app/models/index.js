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
