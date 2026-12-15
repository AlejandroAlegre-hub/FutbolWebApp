-- Sprint 3: nacionalidades para el desplegable de jugador y entrenador
-- Se puede ejecutar mas de una vez sin duplicar datos.

-- CodeMast.Code admitia 10 caracteres y "Mozambiqueño" tiene 12.
-- Se iguala al tamaño de Nacionalidad en jugador y entrenador (50).
ALTER TABLE football.codemast MODIFY Code VARCHAR(50) NOT NULL;

-- Tipo de codigo
INSERT INTO football.codetype (Type, Description, Comment)
VALUES ('NACION', 'Nacionalidades', 'Nacionalidades de jugadores y entrenadores')
ON DUPLICATE KEY UPDATE Description = 'Nacionalidades';

-- Solo las nacionalidades que ya tienen los jugadores y entrenadores
INSERT INTO football.codemast (Type, Code, Description)
SELECT 'NACION', n.Nacionalidad, n.Nacionalidad
FROM (
    SELECT Nacionalidad FROM football.jugador
    UNION
    SELECT Nacionalidad FROM football.entrenador
) AS n
WHERE n.Nacionalidad IS NOT NULL AND n.Nacionalidad <> ''
ON DUPLICATE KEY UPDATE Description = n.Nacionalidad;

-- Comprobacion: deben salir 19 filas
SELECT * FROM football.codemast WHERE Type = 'NACION' ORDER BY Code;
