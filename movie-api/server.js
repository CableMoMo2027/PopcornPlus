// // server.js
// require('dotenv').config();
// const express = require('express');
// const mongoose = require('mongoose');
// const cors = require('cors');
// const helmet = require('helmet');
// const rateLimit = require('express-rate-limit');
// const mongoSanitize = require('express-mongo-sanitize');
// const morgan = require('morgan');

// const app = express();
// app.use(helmet());
// app.use(cors());
// app.use(express.json());
// app.use(mongoSanitize());
// app.use(morgan('dev'));
// app.use('/uploads', express.static('uploads'));

// // routes
// app.use('/api/users', require('./routes/users'));
// app.use('/api/movies', require('./routes/movies'));

// const PORT = process.env.PORT || 5000;
// mongoose.connect(process.env.MONGODB_URI)
//   .then(()=> app.listen(PORT, ()=> console.log(`Server started ${PORT}`)))
//   .catch(err => console.error('DB connect error', err));


// let movies = [
//   { id: 1, title: "Inception", year: 2010 },
//   { id: 2, title: "Interstellar", year: 2014 },
//   { id: 3, title: "The Dark Knight", year: 2008 }
// ];

// // ดึงข้อมูลหนังจาก id
// app.get("/api/movies/:id", (req, res) => {
//   const movie = movies.find(m => m.id === parseInt(req.params.id));
//   if (!movie) return res.status(404).json({ message: "Movie not found" });
//   res.json(movie);
// });

// server.js
require('dotenv').config();
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const mongoSanitize = require('express-mongo-sanitize');
const morgan = require('morgan');

const Movie = require('./models/Movie'); // ✅ import model

const app = express();
app.use(helmet());
app.use(cors());
app.use(express.json());
app.use(mongoSanitize());
app.use(morgan('dev'));
app.use('/uploads', express.static('uploads'));

// routes
app.use('/api/users', require('./routes/users'));
// (สามารถคง routes/movies เดิมไว้ได้ แต่เราจะเพิ่มตัวอย่างตรงนี้)

const PORT = process.env.PORT || 5000;
mongoose.connect(process.env.MONGODB_URI)
  .then(()=> app.listen(PORT, ()=> console.log(`Server started ${PORT}`)))
  .catch(err => console.error('DB connect error', err));


// ✅ Routes CRUD (Movies)

// GET all movies
app.get("/api/movies", async (req, res) => {
  try {
    const movies = await Movie.find();
    res.json(movies);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// GET movie by id
app.get("/api/movies/:id", async (req, res) => {
  try {
    const movie = await Movie.findById(req.params.id);
    if (!movie) return res.status(404).json({ message: "Movie not found" });
    res.json(movie);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// POST create movie
app.post("/api/movies", async (req, res) => {
  try {
    const movie = new Movie(req.body);
    await movie.save();
    res.status(201).json(movie);
  } catch (err) {
    res.status(400).json({ message: err.message });
  }
});

// DELETE movie
app.delete("/api/movies/:id", async (req, res) => {
  try {
    const result = await Movie.findByIdAndDelete(req.params.id);
    if (!result) return res.status(404).json({ message: "Movie not found" });
    res.json({ message: "Movie deleted" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});
