require("dotenv").config();
const express = require("express");
const axios = require("axios");
const cors = require("cors");

const app = express();
app.use(cors());

const PORT = process.env.PORT || 3000;
const TMDB_KEY = process.env.TMDB_KEY;

// route ทดสอบ
app.get("/", (req, res) => {
  res.send("Movie API server is running 🎬");
});

// search movie
app.get("/search", async (req, res) => {
  try {
    const query = req.query.q;
    if (!query) return res.status(400).json({ error: "Missing query param q" });

    const url = `https://api.themoviedb.org/3/search/movie?api_key=$30c5774aca8c2552da7fb92503b85324&language=th-TH&query=${encodeURIComponent(
      query
    )}`;

    const response = await axios.get(url);
    res.json(response.data);
  } catch (err) {
    console.error(err.message);
    res.status(500).json({ error: "Failed to fetch from TMDb" });
  }
});

// movie detail
app.get("/movie/:id", async (req, res) => {
  try {
    const { id } = req.params;
    const url = `https://api.themoviedb.org/3/movie/${id}?api_key=${TMDB_KEY}&language=th-TH&append_to_response=credits,videos`;
    const response = await axios.get(url);
    res.json(response.data);
  } catch (err) {
    console.error(err.message);
    res.status(500).json({ error: "Failed to fetch detail" });
  }
});

app.listen(PORT, () => console.log(`🚀 Server running on http://localhost:${PORT}`));
