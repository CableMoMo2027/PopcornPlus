// // models/Movie.js
// const mongoose = require("mongoose");

// const movieSchema = new mongoose.Schema({
//   title: { type: String, required: true },
//   year: Number,
//   description: String,
//   director: String,
//   genres: [String],
//   posterUrl: String
// }, { timestamps: true });

// module.exports = mongoose.model("Movie", movieSchema);



// const Movie = require('./models/Movie');

// // ดึงข้อมูลหนังจาก MongoDB
// app.get("/api/movies/:id", async (req, res) => {
//   try {
//     const movie = await Movie.findById(req.params.id);
//     if (!movie) return res.status(404).json({ message: "Movie not found" });
//     res.json(movie);
//   } catch (err) {
//     res.status(500).json({ message: err.message });
//   }
// });


const mongoose = require("mongoose");

const movieSchema = new mongoose.Schema({
  title: { type: String, required: true },
  year: Number,
  description: String,
  director: String,
  genres: [String],
  posterUrl: String
}, { timestamps: true });

module.exports = mongoose.model("Movie", movieSchema);
