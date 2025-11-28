CREATE TABLE IF NOT EXISTS types (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS trainers (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS pokemons (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  nickname TEXT,
  type_id INTEGER NOT NULL REFERENCES types(id) ON DELETE RESTRICT,
  trainer_id INTEGER REFERENCES trainers(id) ON DELETE SET NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  CONSTRAINT unique_pokemon_per_trainer UNIQUE(name, trainer_id)
);

CREATE INDEX IF NOT EXISTS idx_pokemons_type_id ON pokemons(type_id);
CREATE INDEX IF NOT EXISTS idx_pokemons_trainer_id ON pokemons(trainer_id);

-- === 3) Representative / iconic Pokémon for each trainer (safe subqueries for types & trainers) ===

INSERT INTO types (name) VALUES
('Normal'), ('Fire'), ('Water'), ('Grass'), ('Electric'),
('Ice'), ('Fighting'), ('Poison'), ('Ground'), ('Flying'),
('Psychic'), ('Bug'), ('Rock'), ('Ghost'), ('Dragon'),
('Dark'), ('Steel'), ('Fairy')
ON CONFLICT DO NOTHING;

-- --- Ash (Kanto)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', 'Pika',
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kanto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Bulbasaur', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kanto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Charmander', 'Blaze',
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kanto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Squirtle', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kanto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pidgeotto', NULL,
        (SELECT id FROM types WHERE name = 'Flying'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kanto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Butterfree', NULL,
        (SELECT id FROM types WHERE name = 'Bug'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kanto)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Orange Islands)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', 'Pika',
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ash (Orange Islands)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Charizard', 'Blaze',
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Ash (Orange Islands)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Squirtle', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Orange Islands)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Bulbasaur', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Orange Islands)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Tauros', NULL,
        (SELECT id FROM types WHERE name = 'Normal'),
        (SELECT id FROM trainers WHERE name = 'Ash (Orange Islands)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Lapras', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Orange Islands)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Johto)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', 'Pika',
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ash (Johto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Cyndaquil', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Ash (Johto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Totodile', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Johto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Noctowl', NULL,
        (SELECT id FROM types WHERE name = 'Flying'),
        (SELECT id FROM trainers WHERE name = 'Ash (Johto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Chikorita', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Johto)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Heracross', NULL,
        (SELECT id FROM types WHERE name = 'Bug'),
        (SELECT id FROM trainers WHERE name = 'Ash (Johto)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Hoenn)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Treecko', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Hoenn)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Taillow', NULL,
        (SELECT id FROM types WHERE name = 'Flying'),
        (SELECT id FROM trainers WHERE name = 'Ash (Hoenn)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Corphish', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Hoenn)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Torkoal', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Ash (Hoenn)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Snorunt', NULL,
        (SELECT id FROM types WHERE name = 'Ice'),
        (SELECT id FROM trainers WHERE name = 'Ash (Hoenn)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Sceptile', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Hoenn)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Sinnoh)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Staraptor', NULL,
        (SELECT id FROM types WHERE name = 'Flying'),
        (SELECT id FROM trainers WHERE name = 'Ash (Sinnoh)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Torterra', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Sinnoh)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Infernape', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Ash (Sinnoh)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Buizel', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Sinnoh)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Gliscor', NULL,
        (SELECT id FROM types WHERE name = 'Rock'),
        (SELECT id FROM trainers WHERE name = 'Ash (Sinnoh)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Gible', NULL,
        (SELECT id FROM types WHERE name = 'Dragon'),
        (SELECT id FROM trainers WHERE name = 'Ash (Sinnoh)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Unova)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', 'Pika',
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ash (Unova)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Oshawott', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Unova)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pignite', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Ash (Unova)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Snivy', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Unova)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Unfezant', NULL,
        (SELECT id FROM types WHERE name = 'Flying'),
        (SELECT id FROM trainers WHERE name = 'Ash (Unova)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Scraggy', NULL,
        (SELECT id FROM types WHERE name = 'Dark'),
        (SELECT id FROM trainers WHERE name = 'Ash (Unova)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Kalos)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', 'Pika',
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kalos)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Frogadier', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kalos)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Talonflame', NULL,
        (SELECT id FROM types WHERE name = 'Flying'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kalos)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Hawlucha', NULL,
        (SELECT id FROM types WHERE name = 'Fighting'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kalos)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Noivern', NULL,
        (SELECT id FROM types WHERE name = 'Flying'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kalos)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Greninja', 'Ash-Greninja',
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Ash (Kalos)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Alola)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', 'Pika',
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ash (Alola)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Rowlet', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Ash (Alola)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Lycanroc', NULL,
        (SELECT id FROM types WHERE name = 'Normal'),
        (SELECT id FROM trainers WHERE name = 'Ash (Alola)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Incineroar', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Ash (Alola)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Naganadel', NULL,
        (SELECT id FROM types WHERE name = 'Dragon'),
        (SELECT id FROM trainers WHERE name = 'Ash (Alola)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Poipole', NULL,
        (SELECT id FROM types WHERE name = 'Fairy'),
        (SELECT id FROM trainers WHERE name = 'Ash (Alola)'))
ON CONFLICT DO NOTHING;

-- --- Ash (Journeys/Masters)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', 'Pika',
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ash (Journeys/Masters)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Dragonite', NULL,
        (SELECT id FROM types WHERE name = 'Dragon'),
        (SELECT id FROM trainers WHERE name = 'Ash (Journeys/Masters)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Gengar', NULL,
        (SELECT id FROM types WHERE name = 'Ghost'),
        (SELECT id FROM trainers WHERE name = 'Ash (Journeys/Masters)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Lucario', NULL,
        (SELECT id FROM types WHERE name = 'Fighting'),
        (SELECT id FROM trainers WHERE name = 'Ash (Journeys/Masters)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Sirfetch', NULL,
        (SELECT id FROM types WHERE name = 'Fighting'),
        (SELECT id FROM trainers WHERE name = 'Ash (Journeys/Masters)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Dracovish', NULL,
        (SELECT id FROM types WHERE name = 'Dragon'),
        (SELECT id FROM trainers WHERE name = 'Ash (Journeys/Masters)'))
ON CONFLICT DO NOTHING;

-- --- Companions & recurring characters (Misty, Brock, etc.)
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Staryu', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Misty'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Starmie', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Misty'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Onix', NULL,
        (SELECT id FROM types WHERE name = 'Rock'),
        (SELECT id FROM trainers WHERE name = 'Brock'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Geodude', NULL,
        (SELECT id FROM types WHERE name = 'Rock'),
        (SELECT id FROM trainers WHERE name = 'Brock'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Blastoise', NULL,
        (SELECT id FROM types WHERE name = 'Water'),
        (SELECT id FROM trainers WHERE name = 'Gary Oak'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Umbreon', NULL,
        (SELECT id FROM types WHERE name = 'Dark'),
        (SELECT id FROM trainers WHERE name = 'Gary Oak'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Torchic', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'May'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Glaceon', NULL,
        (SELECT id FROM types WHERE name = 'Ice'),
        (SELECT id FROM trainers WHERE name = 'Dawn'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pancham', NULL,
        (SELECT id FROM types WHERE name = 'Fighting'),
        (SELECT id FROM trainers WHERE name = 'Serena'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Axew', NULL,
        (SELECT id FROM types WHERE name = 'Fighting'),
        (SELECT id FROM trainers WHERE name = 'Iris'))
ON CONFLICT DO NOTHING;

-- --- Team Rocket core
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Wobbuffet', NULL,
        (SELECT id FROM types WHERE name = 'Normal'),
        (SELECT id FROM trainers WHERE name = 'Jessie'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Arbok', NULL,
        (SELECT id FROM types WHERE name = 'Poison'),
        (SELECT id FROM trainers WHERE name = 'Jessie'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Weezing', NULL,
        (SELECT id FROM types WHERE name = 'Poison'),
        (SELECT id FROM trainers WHERE name = 'James'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Meowth', NULL,
        (SELECT id FROM types WHERE name = 'Normal'),
        (SELECT id FROM trainers WHERE name = 'Meowth'))
ON CONFLICT DO NOTHING;

-- --- Major rivals & their iconic Pokémon
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Infernape', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Paul (Rival)'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Darkrai', NULL,
        (SELECT id FROM types WHERE name = 'Dark'),
        (SELECT id FROM trainers WHERE name = 'Tobias'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Pikachu', NULL,
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Ritchie'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Servine', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Trip'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Hydreigon', NULL,
        (SELECT id FROM types WHERE name = 'Dragon'),
        (SELECT id FROM trainers WHERE name = 'Cameron'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Roggenrola', NULL,
        (SELECT id FROM types WHERE name = 'Rock'),
        (SELECT id FROM trainers WHERE name = 'Stephan'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Torkoal', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Harrison'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Tyranitar', NULL,
        (SELECT id FROM types WHERE name = 'Rock'),
        (SELECT id FROM trainers WHERE name = 'Tyson'))
ON CONFLICT DO NOTHING;

-- --- Iconic Gym Leaders / Champions and their signature Pokemon
INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Raichu', NULL,
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Lt. Surge'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Vileplume', NULL,
        (SELECT id FROM types WHERE name = 'Grass'),
        (SELECT id FROM trainers WHERE name = 'Erika'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Alakazam', NULL,
        (SELECT id FROM types WHERE name = 'Psychic'),
        (SELECT id FROM trainers WHERE name = 'Sabrina'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Miltank', NULL,
        (SELECT id FROM types WHERE name = 'Normal'),
        (SELECT id FROM trainers WHERE name = 'Whitney'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Arcanine', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Blaine'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Rhydon', NULL,
        (SELECT id FROM types WHERE name = 'Ground'),
        (SELECT id FROM trainers WHERE name = 'Giovanni'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Luxray', NULL,
        (SELECT id FROM types WHERE name = 'Electric'),
        (SELECT id FROM trainers WHERE name = 'Volkner'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Garchomp', NULL,
        (SELECT id FROM types WHERE name = 'Dragon'),
        (SELECT id FROM trainers WHERE name = 'Lance'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Lucario', NULL,
        (SELECT id FROM types WHERE name = 'Fighting'),
        (SELECT id FROM trainers WHERE name = 'Steven'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Charizard', NULL,
        (SELECT id FROM types WHERE name = 'Fire'),
        (SELECT id FROM trainers WHERE name = 'Leon'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Gardevoir', NULL,
        (SELECT id FROM types WHERE name = 'Psychic'),
        (SELECT id FROM trainers WHERE name = 'Diantha'))
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Mewtwo', 'Psystrike',
        (SELECT id FROM types WHERE name = 'Psychic'),
        NULL)
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Rayquaza', 'Sky Serpent',
        (SELECT id FROM types WHERE name = 'Dragon'),
        NULL)
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Zapdos', 'Thunder King',
        (SELECT id FROM types WHERE name = 'Electric'),
        NULL)
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Darkrai', 'Nightmare',
        (SELECT id FROM types WHERE name = 'Dark'),
        NULL)
ON CONFLICT DO NOTHING;

INSERT INTO pokemons (name, nickname, type_id, trainer_id)
VALUES ('Togekiss', 'Angel',
        (SELECT id FROM types WHERE name = 'Fairy'),
        NULL)
ON CONFLICT DO NOTHING;


