const validate = require('./validaLogin');
const prisma = require('../data/prisma');

const validarAdmin = (req, res, next) => {
    validate(req, res, async () => {
        try {
            const usuario = await prisma.usuario.findUnique({
                where: { id: req.headers.user.id },
                select: { cargo: true }
            });

            console.log("Cargo no token:", req.headers.user.cargo);
            console.log("Cargo no banco:", usuario?.cargo);

            if (req.headers.user.cargo !== 'ADM' || usuario?.cargo !== 'ADM') {
                return res.status(403).json({ erro: 'Sem nível de acesso.' });
            }

            next();
        } catch (err) {
            return res.status(500).json({ erro: 'Erro ao verificar permissão.' });
        }
    });
};

module.exports = validarAdmin;