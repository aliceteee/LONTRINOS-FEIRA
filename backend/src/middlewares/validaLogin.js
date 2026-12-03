const jsonwebtoken = require("jsonwebtoken");

const validate = (req, res, next) => {
    const token = req.headers.authorization?.match(/^Bearer\s+(\S+)$/i)?.[1];

    if (!token) {
        return res.status(401).json({ message: "Access Denied. No token provided." });
    }

    try {
        const payload = jsonwebtoken.verify(token, process.env.SECRET_JWT);
        if (!Number.isInteger(payload.id) || payload.id <= 0) return res.status(401).json({ message: "Token inválido." });
        req.headers.user = payload;
        return next();
    } catch (err) {
        return res.status(401).json({ message: "Token inválido ou expirado." });
    }
};

module.exports = validate;
