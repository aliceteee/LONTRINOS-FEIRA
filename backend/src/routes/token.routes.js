const router = require('express').Router();
const jsonwebtoken = require('jsonwebtoken');
const bcrypt = require('bcrypt');
const prisma = require('../data/prisma');
const validarAdmin = require('../middlewares/validaAdmin');

router.post('/gerar', async (req, res) => {
    try {
        const { email, senha } = req.body || {};
        if (typeof email !== 'string' || typeof senha !== 'string') return res.status(400).json({ erro: 'Informe email e senha.' });
        const usuario = await prisma.usuario.findUnique({ where: { email } });
        if (!usuario || usuario.cargo !== 'ADM' || !(await bcrypt.compare(senha, usuario.senha))) {
            return res.status(401).json({ erro: 'Credenciais inválidas.' });
        }
        const token = jsonwebtoken.sign({ id: usuario.id, cargo: usuario.cargo }, process.env.SECRET_JWT, { expiresIn: '1h' });
        return res.json({ token });
    } catch (err) {
        return res.status(500).json({ erro: 'Erro ao gerar token.' });
    }
});
router.get('/validar', validarAdmin, (req, res) => res.json({ ok: true, cargo: 'ADM' }));
module.exports = router;
