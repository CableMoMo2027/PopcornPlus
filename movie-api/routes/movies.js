const router = require('express').Router();
const ctrl = require('../controllers/movies');
const auth = require('../middleware/auth');
const upload = require('../middleware/upload');

router.get('/', ctrl.getMovies);
router.get('/:id', ctrl.getMovieById);
router.post('/', auth, upload.single('poster'), ctrl.createMovie);
router.put('/:id', auth, upload.single('poster'), ctrl.updateMovie);
router.delete('/:id', auth, ctrl.deleteMovie);

module.exports = router;
