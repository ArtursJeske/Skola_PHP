
CREATE TABLE IF NOT EXISTS viesu_gramata (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vards VARCHAR(100),
    zina TEXT
);


CREATE TABLE IF NOT EXISTS lietotaji (
    id INT AUTO_INCREMENT PRIMARY KEY,
    lietotajvards VARCHAR(20) UNIQUE NOT NULL,
    parole_hash VARCHAR(255) NOT NULL,
    loma VARCHAR(20) NOT NULL
);

-- parole: test1234
INSERT INTO lietotaji (lietotajvards, parole_hash, loma)
VALUES ('admin', '$2y$10$KIDwMLtSrEjX7cKORQ.rVOVoaC.wDuxcODG/LjsnZeO/1vKnoj9ZW', 'admin')
ON DUPLICATE KEY UPDATE lietotajvards = lietotajvards;

