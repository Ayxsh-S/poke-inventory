const db = require("../db");
exports.index = async (req, res) => {
    const result = await db.query(`SELECT p.*, t.name as type_name, tr.name as trainer_name
        FROM pokemons p
        JOIN types t ON p.type_id = t.id
        LEFT JOIN trainers tr ON p.trainer_id = tr.id
        ORDER BY p.name
        `);
    res.render("pokemons/index", { pokemons: result.rows });
};
exports.show = async (req, res) => {
    const { id } = req.params;
    const result = await db.query (
        `SELECT p.*, t.name as type_name, tr.name as trainer_name
        FROM pokemons p 
        JOIN types t ON p.type_id = t.id
        LEFT JOIN trainers tr ON p.trainer_id = tr.id
        WHERE p.id = $1`,
        [id]
    );
    if (result.rowCount === 0) return res.status(404).send("Pokemon not found");
    res.render("pokemons/show", { pokemon: result.rows[0] });
};
exports.newForm = async (req, res) => {
    const types = (await db.query("SELECT * FROM types ORDER BY name")).rows;
    const trainers = (await db.query("SELECT * FROM trainers ORDER BY name")).rows;
    res.render("pokemons/form", { pokemon: null, types, trainers });
}
exports.create = async (req, res) => {
    const { name, nickname, type_id, trainer_id } = req.body;
    await db.query("INSERT INTO pokemons (name, nickname, type_id, trainer_id) VALUES ($1, $2, $3, $4)", [name, nickname || null, type_id, trainer_id || null]);
    res.redirect("/pokemons");
};
exports.editForm = async (req, res) => {
    const { id } = req.params;
    const pokemonRes = await db.query("SELECT * FROM pokemons WHERE id = $1", [id]);
    if (pokemonRes.rowCount === 0) return res.status(404).send("Pokemon not found");
    const types = (await db.query("SELECT * FROM types ORDER BY name")).rows;
    const trainers = (await db.query("SELECT * FROM trainers ORDER BY name")).rows;
    res.render("pokemons/form", { pokemon: pokemonRes.rows[0], types, trainers });
};
exports.update = async (req, res) => {
    const { id } = req.params;
    const { name, nickname, type_id, trainer_id } = req.body;
    await db.query("UPDATE pokemons SET name = $1, nickname = $2, type_id = $3, trainer_id = $4 WHERE id = $5", [name, nickname || null, type_id, trainer_id || null, id]);
    res.redirect(`/pokemons/${id}`);
}
exports.delete = async (req, res) => {
    const { id } = req.params;
    await db.query("DELETE FROM pokemons WHERE id = $1", [id]);
    res.redirect("/pokemons");
};