const multer = require('multer');
const path = require('path');

const storage = multer.diskStorage({
  destination: (req, file, cb) => cb(null, './uploads/'),
  filename: (req, file, cb) => cb(null, Date.now() + path.extname(file.originalname))
});
const fileFilter = (req, file, cb) => {
  const allowed = /jpeg|jpg|png/;
  cb(allowed.test(path.extname(file.originalname).toLowerCase()) ? null : new Error('Only images'), true);
};

module.exports = multer({ storage, fileFilter });
