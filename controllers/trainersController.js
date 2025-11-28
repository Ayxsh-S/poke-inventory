const db = require("../db");

exports.index = async (req, res) => {
  try {
    const result = await db.query("SELECT * FROM trainers ORDER BY name");
    res.render("trainers/index", { trainers: result.rows });
  } catch (err) {
    console.error("Error fetching trainers:", err);
    res.status(500).send("Internal Server Error");
  }
};
exports.show = async (req, res) => {
  const { id } = req.params;
  try {
    const trainerRes = await db.query("SELECT * FROM trainers WHERE id = $1", [id]);
    if (trainerRes.rowCount === 0) return res.status(404).send("Trainer not found");
    const pokemonsRes = await db.query(
      "SELECT * FROM pokemons WHERE trainer_id = $1 ORDER BY name",
      [id]
    );
    res.render("trainers/show", { trainer: trainerRes.rows[0], pokemons: pokemonsRes.rows });
  } catch (err) {
    console.error("Error fetching trainer/show:", err);
    res.status(500).send("Internal Server Error");
  }
};
exports.newForm = (req, res) => {
  res.render("trainers/form", { trainer: null });
};
exports.create = async (req, res) => {
  const { name } = req.body;
  if (!name || !name.trim()) {
    return res.status(400).render("trainers/form", { trainer: null, error: "Name is required" });
  }
  try {
    await db.query("INSERT INTO trainers (name) VALUES ($1)", [name.trim()]);
    return res.redirect("/trainers");
  } catch (err) {
    console.error("Error creating trainer:", err);
    res.status(500).send("Internal Server Error");
  }
};
exports.editForm = async (req, res) => {
  const { id } = req.params;
  try {
    const result = await db.query("SELECT * FROM trainers WHERE id = $1", [id]);
    if (result.rowCount === 0) return res.status(404).send("Trainer not found");
    res.render("trainers/form", { trainer: result.rows[0] });
  } catch (err) {
    console.error("Error fetching trainer for edit:", err);
    res.status(500).send("Internal Server Error");
  }
};
exports.update = async (req, res) => {
  const { id } = req.params;
  const { name } = req.body;
  if (!name || !name.trim()) {
    const result = await db.query("SELECT * FROM trainers WHERE id = $1", [id]);
    const trainer = result.rowCount ? result.rows[0] : null;
    return res.status(400).render("trainers/form", { trainer, error: "Name is required" });
  }
  try {
    const updateRes = await db.query(
      "UPDATE trainers SET name = $1 WHERE id = $2",
      [name.trim(), id]
    );
    if (updateRes.rowCount === 0) return res.status(404).send("Trainer not found");
    return res.redirect(`/trainers/${id}`);
  } catch (err) {
    console.error("Error updating trainer:", err);
    res.status(500).send("Internal Server Error");
  }
};
exports.delete = async (req, res) => {
  const { id } = req.params;
  try {
    const delRes = await db.query("DELETE FROM trainers WHERE id = $1", [id]);
    if (delRes.rowCount === 0) return res.status(404).send("Trainer not found");
    return res.redirect("/trainers");
  } catch (err) {
    console.error("Error deleting trainer:", err);
    res.status(500).send("Internal Server Error");
  }
};
