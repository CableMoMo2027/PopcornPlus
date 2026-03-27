const Movie = require('../models/Movie');

exports.getMovies = async (req, res) => {
  try {
    const { page = 1, limit = 10, q, genre, sort = '-createdAt' } = req.query;
    const filter = {};
    if(q) filter.$or = [{ title: new RegExp(q, 'i') }, { description: new RegExp(q, 'i') }];
    if(genre) filter.genres = genre;
    const movies = await Movie.find(filter)
      .sort(sort)
      .skip((page-1)*limit)
      .limit(parseInt(limit));
    const total = await Movie.countDocuments(filter);
    res.json({ data: movies, meta: { total, page: Number(page), limit: Number(limit) }});
  } catch(err){ res.status(500).json({ message: err.message }); }
};

exports.getMovieById = async (req, res) => {
  try {
    const m = await Movie.findById(req.params.id);
    if(!m) return res.status(404).json({ message: 'Not found' });
    res.json(m);
  } catch(err){ res.status(500).json({ message: err.message }); }
};

exports.createMovie = async (req, res) => {
  try {
    const payload = req.body;
    if(req.file) payload.posterUrl = `/uploads/${req.file.filename}`;
    const movie = new Movie(payload);
    await movie.save();
    res.status(201).json(movie);
  } catch(err){ res.status(400).json({ message: err.message }); }
};

exports.updateMovie = async (req, res) => {
  try {
    const payload = req.body;
    if(req.file) payload.posterUrl = `/uploads/${req.file.filename}`;
    const movie = await Movie.findByIdAndUpdate(req.params.id, payload, { new: true });
    if(!movie) return res.status(404).json({ message: 'Not found' });
    res.json(movie);
  } catch(err){ res.status(400).json({ message: err.message }); }
};

exports.deleteMovie = async (req, res) => {
  try {
    await Movie.findByIdAndDelete(req.params.id);
    res.json({ message: 'Deleted' });
  } catch(err){ res.status(500).json({ message: err.message }); }
};
