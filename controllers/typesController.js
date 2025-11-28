const db = require("../db");
exports.index = async (req, res) => {
  try {
    const result = await db.query("SELECT * FROM types ORDER BY name");
    res.render("types/index", { types: result.rows });
  } catch (err) {
    console.error(err);
    res.status(500).send("Error loading types");
  }
};
exports.show = async (req, res) => {
  const { id } = req.params;
  try {
    const typeRes = await db.query("SELECT * FROM types WHERE id = $1", [id]);
    if (typeRes.rowCount === 0) return res.status(404).send("Type not found");

    const pokemons = await db.query(
      "SELECT * FROM pokemons WHERE type_id = $1 ORDER BY name",
      [id]
    );

    res.render("types/show", { type: typeRes.rows[0], pokemons: pokemons.rows });
  } catch (err) {
    console.error(err);
    res.status(500).send("Error loading type");
  }
};
exports.newForm = (req, res) => {
  res.render("types/form", { type: null, error: null });
};

exports.create = async (req, res) => {
  const { name } = req.body;
  if (!name || !name.trim()) {
    return res.status(400).render("types/form", {
      type: null,
      error: "Name is required",
    });
  }
  try {
    await db.query("INSERT INTO types (name) VALUES ($1)", [name.trim()]);
    res.redirect("/types");
  } catch (err) {
    console.error(err);
    if (err.code === "23505") {
      return res.status(400).render("types/form", {
        type: null,
        error: "A type with that name already exists",
      });
    }

    res.status(500).send("Error creating type");
  }
};
exports.editForm = async (req, res) => {
  const { id } = req.params;
  try {
    const typeRes = await db.query("SELECT * FROM types WHERE id = $1", [id]);
    if (typeRes.rowCount === 0) return res.status(404).send("Type not found");
    res.render("types/form", { type: typeRes.rows[0], error: null });
  } catch (err) {
    console.error(err);
    res.status(500).send("Error loading edit form");
  }
};
exports.update = async (req, res) => {
  const { id } = req.params;
  const { name } = req.body;
  if (!name || !name.trim()) {
    return res.status(400).render("types/form", {
      type: { id, name: "" },
      error: "Name is required",
    });
  }

  try {
    const result = await db.query(
      "UPDATE types SET name = $1 WHERE id = $2",
      [name.trim(), id]
    );

    if (result.rowCount === 0) return res.status(404).send("Type not found");
    res.redirect(`/types/${id}`);
  } catch (err) {
    console.error(err);

    if (err.code === "23505") {
      return res.status(400).render("types/form", {
        type: { id, name },
        error: "A type with that name already exists",
      });
    }

    res.status(500).send("Error updating type");
  }
};
exports.delete = async (req, res) => {
  const { id } = req.params;
  try {
    const result = await db.query("DELETE FROM types WHERE id = $1", [id]);

    if (result.rowCount === 0) return res.status(404).send("Type not found");
    res.redirect("/types");
  } catch (err) {
    console.error(err);
    if (err.code === "23503") {
      return res.status(400).send(
        "Cannot delete type: it still has pokemons. Remove or reassign them first."
      );
    }
    res.status(500).send("Error deleting type. There are still pokemon with that type. Delete them first.");
  }
};
