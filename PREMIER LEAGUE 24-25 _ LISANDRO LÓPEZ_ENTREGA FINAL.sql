
DROP DATABASE IF EXISTS premierleague;
CREATE DATABASE premierleague;
USE premierleague;



CREATE TABLE temporada (
    id_temporada INT AUTO_INCREMENT PRIMARY KEY,
    ano_inicio YEAR NOT NULL,
    ano_fin YEAR NOT NULL
);

CREATE TABLE equipo (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100)
);

CREATE TABLE entrenador (
    id_entrenador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    id_equipo INT NOT NULL,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);

CREATE TABLE jugador (
    id_jugador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    posicion VARCHAR(50),
    id_equipo INT NOT NULL,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);

CREATE TABLE partido (
    id_partido INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    id_temporada INT NOT NULL,
    id_equipo1 INT NOT NULL,
    id_equipo2 INT NOT NULL,
    resultado VARCHAR(20),
    FOREIGN KEY (id_temporada) REFERENCES temporada(id_temporada),
    FOREIGN KEY (id_equipo1) REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_equipo2) REFERENCES equipo(id_equipo)
);

CREATE TABLE evento (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    id_partido INT NOT NULL,
    id_jugador INT NOT NULL,
    tipo_evento VARCHAR(50) NOT NULL,
    minuto INT NOT NULL,
    FOREIGN KEY (id_partido) REFERENCES partido(id_partido),
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador)
);

CREATE TABLE estadistica_jugador (
    id_estad INT AUTO_INCREMENT PRIMARY KEY,
    id_jugador INT NOT NULL,
    id_temporada INT NOT NULL,
    gol INT DEFAULT 0,
    asistencia INT DEFAULT 0,
    tarjeta_amarilla INT DEFAULT 0,
    tarjeta_roja INT DEFAULT 0,
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador),
    FOREIGN KEY (id_temporada) REFERENCES temporada(id_temporada)
);

CREATE TABLE clasificacion (
    id_clasif INT AUTO_INCREMENT PRIMARY KEY,
    id_temporada INT NOT NULL,
    id_equipo INT NOT NULL,
    punto INT DEFAULT 0,
    gol_favor INT DEFAULT 0,
    gol_contra INT DEFAULT 0,
    posicion INT,
    partido_jugado INT DEFAULT 0,
    FOREIGN KEY (id_temporada) REFERENCES temporada(id_temporada),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);


CREATE TABLE arbitro (
    id_arbitro INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50)
);

CREATE TABLE estadio (
    id_estadio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    ciudad VARCHAR(100),
    capacidad INT,
    ano_inauguracion YEAR,
    id_equipo INT,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);

CREATE TABLE patrocinador (
    id_patrocinador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    industria VARCHAR(100),
    pais VARCHAR(50)
);

CREATE TABLE contrato (
    id_contrato INT AUTO_INCREMENT PRIMARY KEY,
    id_jugador INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    salario DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador)
);

CREATE TABLE lesion (
    id_lesion INT AUTO_INCREMENT PRIMARY KEY,
    id_jugador INT NOT NULL,
    tipo VARCHAR(100),
    fecha_inicio DATE,
    fecha_fin DATE,
    estado VARCHAR(50),
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador)
);

CREATE TABLE transferencia (
    id_transferencia INT AUTO_INCREMENT PRIMARY KEY,
    id_jugador INT NOT NULL,
    equipo_origen VARCHAR(150),
    equipo_destino VARCHAR(150),
    monto DECIMAL(15,2),
    fecha_transferencia DATE,
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador)
);

CREATE TABLE premio (
    id_premio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    tipo VARCHAR(50),
    monto DECIMAL(15,2),
    id_equipo INT,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);

CREATE TABLE asistencia_partido (
    id_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_partido INT NOT NULL,
    espectadores INT,
    clima VARCHAR(50),
    id_arbitro INT,
    FOREIGN KEY (id_partido) REFERENCES partido(id_partido),
    FOREIGN KEY (id_arbitro) REFERENCES arbitro(id_arbitro)
);

CREATE TABLE contrato_patrocinio (
    id_contrato_patrocinio INT AUTO_INCREMENT PRIMARY KEY,
    id_equipo INT NOT NULL,
    id_patrocinador INT NOT NULL,
    monto_anual DECIMAL(15,2),
    ano_inicio YEAR,
    ano_fin YEAR,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_patrocinador) REFERENCES patrocinador(id_patrocinador)
);


INSERT INTO temporada (ano_inicio, ano_fin) VALUES
(2010,2011),(2011,2012),(2012,2013),(2013,2014),(2014,2015),
(2015,2016),(2016,2017),(2017,2018),(2018,2019),(2019,2020),
(2020,2021),(2021,2022),(2022,2023),(2023,2024),(2024,2025);

INSERT INTO equipo (id_equipo, nombre, ciudad) VALUES
(1, 'arsenal', 'londres'),
(2, 'aston villa', 'birmingham'),
(3, 'bournemouth', 'bournemouth'),
(4, 'brentford', 'londres'),
(5, 'brighton', 'brighton'),
(6, 'burnley', 'burnley'),
(7, 'chelsea', 'londres'),
(8, 'crystal palace', 'londres'),
(9, 'everton', 'liverpool'),
(10, 'fulham', 'londres'),
(11, 'leeds united', 'leeds'),
(12, 'liverpool', 'liverpool'),
(13, 'manchester city', 'manchester'),
(14, 'manchester united', 'manchester'),
(15, 'newcastle united', 'newcastle'),
(16, 'nottingham forest', 'nottingham'),
(17, 'sunderland', 'sunderland'),
(18, 'tottenham hotspur', 'londres'),
(19, 'west ham united', 'londres'),
(20, 'wolverhampton wanderers', 'wolverhampton');

INSERT INTO entrenador (nombre, apellido, id_equipo) VALUES
('mikel', 'arteta', 1),
('unai', 'emery', 2),
('andoni', 'iraola', 3),
('keith', 'andrews', 4),
('fabian', 'hurzeler', 5),
('scott', 'parker', 6),
('enzo', 'maresca', 7),
('oliver', 'glasner', 8),
('david', 'moyes', 9),
('marco', 'silva', 10),
('daniel', 'farke', 11),
('arne', 'slot', 12),
('pep', 'guardiola', 13),
('ruben', 'amorim', 14),
('eddie', 'howe', 15),
('ange', 'postecoglou', 16),
('regis', 'lebris', 17),
('thomas', 'frank', 18),
('nuno', 'santo', 19),
('vitor', 'pereira', 20);

INSERT INTO jugador (id_jugador, nombre, apellido, posicion, id_equipo) VALUES
(1, 'bukayo','saka','delantero',1),
(2, 'martin','odegaard','mediocampista',1),
(3, 'declan','rice','mediocampista',1),
(4, 'gabriel','jesus','delantero',1),
(5, 'william','saliba','defensor',1),
(6,'emiliano','martinez','arquero',2),
(7,'pau','torres','defensor',2),
(8,'amadou','onana','mediocampista',2),
(9,'harvey','elliott','delantero',2),
(10,'ollie','watkins','delantero',2),
(11,'marcos','senesi','defensor',3),
(12,'lewis','cook','mediocampista',3),
(13,'alex','scott','mediocampista',3),
(14,'evanilson','','delantero',3),
(15,'antoine','semenyo','mediocampista',3),
(16,'rico','henry','defensor',4),
(17,'nathan','collins','defensor',4),
(18,'mathias','jensen','mediocampista',4),
(19,'antoni','milambo','mediocampista',4),
(20,'dango','ouattara','delantero',4),
(21,'bart','verbruggen','arquero',5),
(22,'lewis','dunk','defensor',5),
(23,'carlos','baleba','mediocampista',5),
(24,'james','milner','mediocampista',5),
(25,'georginio','rutter','delantero',5),
(26,'kyle','walker','defensor',6),
(27,'lucas','pires','defensor',6),
(28,'josh','cullen','mediocampista',6),
(29,'lyle','foster','delantero',6),
(30,'zeki','amdouni','delantero',6),
(31,'reece','james','defensor',7),
(32,'marc','cucurella','defensor',7),
(33,'cole','palmer','mediocampista',7),
(34,'moises','caicedo','mediocampista',7),
(35,'alejandro','garnacho','delantero',7),
(36,'dean','henderson','arquero',8),
(37,'marc','guehi','defensor',8),
(38,'will','hughes','mediocampista',8),
(39,'ismaila','sarr','delantero',8),
(40,'yeremy','pino','delantero',8),
(41,'jordan','pickford','arquero',9),
(42,'michael','keane','defensor',9),
(43,'idrissa','gueye','mediocampista',9),
(44,'thierno','barry','delantero',9),
(45,'tyler','dibling','delantero',9),
(46,'bernd','leno','arquero',10),
(47,'jorge','cuenca','defensor',10),
(48,'tom','cairney','mediocampista',10),
(49,'josh','king','mediocampista',10),
(50,'raul','jimenez','delantero',10),
(51,'ethan','ampadu','defensor',11),
(52,'jaka','bijol','defensor',11),
(53,'anton','stach','mediocampista',11),
(54,'lukas','nmecha','delantero',11),
(55,'noah','okafor','delantero',11),
(56,'joe','gomez','defensor',12),
(57,'andrew','robertson','defensor',12),
(58,'florian','wirtz','mediocampista',12),
(59,'alexander','isak','delantero',12),
(60,'mohamed','salah','delantero',12),
(61,'john','stones','defensor',13),
(62,'rico','lewis','defensor',13),
(63,'bernardo','silva','mediocampista',13),
(64,'matheus','nunes','mediocampista',13),
(65,'erling','haaland','delantero',13),
(66,'diogo','dalot','defensor',14),
(67,'harry','maguire','defensor',14),
(68,'mason','mount','mediocampista',14),
(69,'bruno','fernandes','mediocampista',14),
(70,'joshua','zirkzee','delantero',14),
(71,'lewis','hall','defensor',15),
(72,'nick','pope','arquero',15),
(73,'tino','livramento','defensor',15),
(74,'yoane','wissa','delantero',15),
(75,'anthony','elanga','delantero',15),
(76,'matz','sels','arquero',16),
(77,'willy','boly','defensor',16),
(78,'elliot','anderson','mediocampista',16),
(79,'ryan','yates','mediocampista',16),
(80,'taiwo','awoniyi','delantero',16),
(81,'simon','moore','arquero',17),
(82,'nordi','mukiele','defensor',17),
(83,'arthur','masuaku','defensor',17),
(84,'granit','xhaka','mediocampista',17),
(85,'brian','brobbey','delantero',17),
(86,'simon','adingra','delantero',17),
(87,'kevin','danso','defensor',18),
(88,'djed','spence','defensor',18),
(89,'yves','bissouma','mediocampista',18),
(90,'lucas','bergvall','mediocampista',18),
(91,'mathys','tel','delantero',18),
(92,'max','kilman','defensor',19),
(93,'lucas','paqueta','mediocampista',19),
(94,'freddie','potts','mediocampista',19),
(95,'luis','guilherme','delantero',19),
(96,'jarrod','bowen','delantero',19),
(97,'sam','johnstone','arquero',20),
(98,'santiago','bueno','defensor',20),
(99,'toti','gomes','defensor',20),
(100,'joao','gomes','mediocampista',20),
(101,'jhon','arias','delantero',20);

INSERT INTO partido (id_partido, fecha, id_temporada, id_equipo1, id_equipo2, resultado) VALUES
(1,'2024-08-10',15,1,2,'2-1'),
(2,'2024-08-11',15,3,4,'1-1'),
(3,'2024-08-12',15,5,6,'0-0'),
(4,'2024-08-13',15,7,8,'3-2'),
(5,'2024-08-13',15,9,10,'0-1'),
(6,'2024-08-14',15,11,12,'1-4'),
(7,'2024-08-15',15,13,14,'2-2'),
(8,'2024-08-16',15,15,16,'0-0'),
(9,'2024-08-17',15,17,18,'1-2'),
(10,'2024-08-18',15,19,20,'2-0'),
(11,'2024-09-01',15,2,3,'1-3'),
(12,'2024-09-07',15,4,5,'0-0'),
(13,'2024-09-14',15,6,7,'0-1'),
(14,'2024-09-21',15,8,9,'2-1'),
(15,'2024-09-28',15,10,11,'1-1'),
(16,'2024-10-05',15,12,13,'0-2'),
(17,'2024-10-12',15,14,15,'3-0'),
(18,'2024-10-19',15,16,17,'1-1');

INSERT INTO evento (id_evento, id_partido, id_jugador, tipo_evento, minuto) VALUES
(1,1,4,'gol',23),
(2,1,3,'tarjeta_amarilla',45),
(3,2,14,'gol',56),
(4,2,11,'tarjeta_amarilla',78),
(5,4,59,'gol',12),
(6,4,60,'gol',67),
(7,5,50,'gol',89),
(8,6,56,'gol',34),
(9,6,58,'asistencia',34),
(10,7,65,'gol',80),
(11,8,74,'tarjeta_amarilla',50),
(12,9,86,'gol',10),
(13,10,96,'gol',44),
(14,11,9,'tarjeta_roja',77),
(15,12,25,'asistencia',15),
(16,13,35,'gol',90),
(17,14,43,'gol',22),
(18,15,49,'tarjeta_amarilla',66);

INSERT INTO estadistica_jugador (id_jugador, id_temporada, gol, asistencia, tarjeta_amarilla, tarjeta_roja) VALUES
(1,15,6,2,1,0),
(2,15,3,5,0,0),
(3,15,1,1,2,0),
(4,15,7,0,1,0),
(5,15,0,0,3,0),
(10,15,9,1,0,0),
(14,15,10,4,2,0),
(15,15,5,3,1,0),
(56,15,4,2,0,0),
(65,15,8,2,1,0),
(60,15,11,6,1,0),
(74,15,3,0,1,0),
(86,15,2,0,0,0),
(59,15,5,1,0,0),
(49,15,1,0,0,0),
(21,15,0,0,0,0),
(22,15,0,0,0,0);

INSERT INTO clasificacion (id_temporada, id_equipo, punto, gol_favor, gol_contra, posicion, partido_jugado) VALUES
(15,1,86,70,20,1,38),
(15,2,72,58,30,2,38),
(15,3,50,45,40,8,38),
(15,4,68,61,35,3,38),
(15,5,65,60,33,4,38),
(15,6,22,28,55,19,38),
(15,7,54,48,36,6,38),
(15,8,46,40,42,9,38),
(15,9,40,35,45,13,38),
(15,10,44,38,39,11,38),
(15,11,30,30,50,16,38),
(15,12,70,75,32,5,38),
(15,13,88,80,25,0,38),
(15,14,52,44,41,7,38),
(15,15,60,54,38,4,38),
(15,16,18,25,65,20,38),
(15,17,10,20,72,20,38),
(15,18,48,42,43,10,38),
(15,19,42,39,47,12,38),
(15,20,36,33,50,15,38);


INSERT INTO arbitro (nombre, apellido, nacionalidad) VALUES
('michael','oliver','inglaterra'),
('anthony','taylor','inglaterra'),
('stuart','attwell','inglaterra'),
('paul','tierney','inglaterra'),
('craig','pawson','inglaterra'),
('simon','hooper','inglaterra'),
('robert','jones','inglaterra'),
('chris','kavanagh','inglaterra'),
('john','brooks','inglaterra'),
('andy','madley','inglaterra');

INSERT INTO estadio (nombre, ciudad, capacidad, ano_inauguracion, id_equipo) VALUES
('emirates stadium','londres',60704,2006,1),
('villa park','birmingham',42785,1907,2),
('vitality stadium','bournemouth',11379,1910,3),
('gtech community stadium','londres',17250,2020,4),
('amex stadium','brighton',31800,2011,5),
('turf moor','burnley',21401,1983,6),
('stamford bridge','londres',40343,1977,7),
('selhurst park','londres',25486,1924,8),
('goodison park','liverpool',39414,1992,9),
('craven cottage','londres',22384,1996,10),
('elland road','leeds',37892,1997,11),
('anfield','liverpool',61276,1984,12),
('etihad stadium','manchester',53400,2002,13),
('old trafford','manchester',74879,1910,14),
('st james park','newcastle',52305,1985,15),
('city ground','nottingham',30445,1998,16),
('stadium of light','sunderland',49000,1997,17),
('tottenham hotspur stadium','londres',62850,2019,18),
('london stadium','londres',62500,2012,19),
('molineux stadium','wolverhampton',32050,1989,20);

INSERT INTO patrocinador (nombre, industria, pais) VALUES
('emirates','aerolinea','emiratos arabes'),
('martini','bebidas','italia'),
('casumo','juegos','islas malta'),
('astropay','fintech','panama'),
('sky bet','entretenimiento','reino unido'),
('etihad airways','aerolinea','emiratos arabes'),
('aia','seguros','china'),
('adidas','indumentaria','alemania'),
('spotify','streaming','estados unidos'),
('jd sports','retail','reino unido');

INSERT INTO contrato_patrocinio (id_equipo, id_patrocinador, monto_anual, ano_inicio, ano_fin) VALUES
(1,1,40000000.00,2023,2026),
(2,5,15000000.00,2024,2026),
(3,3,5000000.00,2022,2025),
(4,4,3500000.00,2024,2025),
(5,2,8000000.00,2021,2024),
(7,8,12000000.00,2022,2025),
(12,6,50000000.00,2021,2026);

INSERT INTO contrato (id_jugador, fecha_inicio, fecha_fin, salario) VALUES
(1,'2022-07-01','2026-06-30',9500000.00),
(2,'2023-07-01','2027-06-30',8500000.00),
(4,'2021-07-01','2025-06-30',10500000.00),
(10,'2023-07-01','2028-06-30',8800000.00),
(60,'2022-07-01','2026-06-30',15000000.00),
(65,'2022-07-01','2027-06-30',17500000.00),
(70,'2024-07-01','2029-06-30',9200000.00),
(74,'2023-07-01','2026-06-30',7000000.00),
(86,'2023-07-01','2027-06-30',5000000.00),
(96,'2021-07-01','2025-06-30',9700000.00);

INSERT INTO lesion (id_jugador, tipo, fecha_inicio, fecha_fin, estado) VALUES
(4,'desgarro muscular','2024-09-10','2024-10-01','recuperacion'),
(10,'rotura ligamentos','2024-08-05','2025-02-01','en_tratamiento'),
(14,'esguince de tobillo','2024-09-01','2024-09-21','recuperado'),
(65,'fractura','2024-07-20','2024-10-15','recuperacion'),
(60,'distension','2024-10-10','2024-10-20','recuperacion');

INSERT INTO transferencia (id_jugador, equipo_origen, equipo_destino, monto, fecha_transferencia) VALUES
(4,'man city','arsenal',45000000.00,'2024-07-15'),
(65,'borussia dortmund','manchester city',60000000.00,'2024-07-01'),
(60,'liverpool','manchester united',75000000.00,'2024-08-01'),
(14,'brazilian club','bournemouth',12000000.00,'2024-06-30'),
(86,'unknown club','sunderland',5000000.00,'2024-07-20');

INSERT INTO premio (nombre, tipo, monto, id_equipo) VALUES
('campeon premier league 24/25','equipo',30000000.00,13),
('subcampeon premier league 24/25','equipo',20000000.00,1),
('maximo goleador','individual',5000000.00,12),
('equipo fair play','equipo',2500000.00,5),
('revelacion del ano','individual',2000000.00,15),
('mejor entrenador','individual',3000000.00,13);

INSERT INTO asistencia_partido (id_partido, espectadores, clima, id_arbitro) VALUES
(1,60704,'soleado',1),
(2,11379,'nublado',3),
(3,31800,'lluvioso',5),
(4,40000,'soleado',2),
(5,18000,'lluvioso',4),
(6,38000,'lluvioso',6),
(7,56000,'soleado',7);


CREATE VIEW vw_equipo_resumen AS
SELECT e.id_equipo,
       e.nombre AS equipo,
       e.ciudad,
       c.punto AS puntos,
       c.posicion,
       c.gol_favor,
       c.gol_contra,
       (SELECT CONCAT(j.nombre,' ',j.apellido) FROM jugador j
         JOIN estadistica_jugador ej ON ej.id_jugador = j.id_jugador
         WHERE j.id_equipo = e.id_equipo AND ej.id_temporada = 15
         ORDER BY ej.gol DESC LIMIT 1) AS goleador_destacado
FROM equipo e
LEFT JOIN clasificacion c ON c.id_equipo = e.id_equipo AND c.id_temporada = 15;

CREATE VIEW vw_goleador_temporada15 AS
SELECT j.id_jugador, CONCAT(j.nombre,' ',j.apellido) AS jugador, j.posicion, e.nombre AS equipo,
       ej.gol, ej.asistencia
FROM jugador j
JOIN estadistica_jugador ej ON ej.id_jugador = j.id_jugador AND ej.id_temporada = 15
JOIN equipo e ON e.id_equipo = j.id_equipo
WHERE ej.gol >= 3
ORDER BY ej.gol DESC, ej.asistencia DESC;

CREATE VIEW vw_evento_partido_reciente AS
SELECT ev.id_evento,
       p.id_partido, p.fecha,
       loc.nombre AS local, vis.nombre AS visitante,
       CONCAT(j.nombre,' ',j.apellido) AS jugador,
       ev.tipo_evento, ev.minuto
FROM evento ev
JOIN partido p ON p.id_partido = ev.id_partido
JOIN jugador j ON j.id_jugador = ev.id_jugador
JOIN equipo loc ON loc.id_equipo = p.id_equipo1
JOIN equipo vis ON vis.id_equipo = p.id_equipo2
WHERE p.fecha >= DATE_SUB((SELECT MAX(fecha) FROM partido), INTERVAL 30 DAY)
ORDER BY p.fecha DESC, ev.minuto ASC;

CREATE VIEW vw_estadios AS
SELECT eq.nombre AS equipo, es.nombre AS estadio, es.capacidad, es.ciudad
FROM estadio es
JOIN equipo eq ON eq.id_equipo = es.id_equipo;

CREATE VIEW vw_patrocinios_activos AS
SELECT eq.nombre AS equipo, p.nombre AS patrocinador, c.monto_anual AS monto, c.ano_inicio, c.ano_fin
FROM contrato_patrocinio c
JOIN equipo eq ON eq.id_equipo = c.id_equipo
JOIN patrocinador p ON p.id_patrocinador = c.id_patrocinador
WHERE YEAR(CURDATE()) BETWEEN c.ano_inicio AND c.ano_fin;

CREATE VIEW vw_transferencias_recientes AS
SELECT j.nombre, j.apellido, t.equipo_origen, t.equipo_destino, t.monto, t.fecha_transferencia
FROM transferencia t
JOIN jugador j ON j.id_jugador = t.id_jugador
WHERE t.fecha_transferencia >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
ORDER BY t.fecha_transferencia DESC;

CREATE VIEW vw_lesiones_activas AS
SELECT j.nombre, j.apellido, l.tipo AS tipo_lesion, l.fecha_inicio, l.fecha_fin, e.nombre AS equipo, l.estado
FROM lesion l
JOIN jugador j ON j.id_jugador = l.id_jugador
JOIN equipo e ON e.id_equipo = j.id_equipo
WHERE l.fecha_fin IS NULL OR l.fecha_fin > CURDATE();

CREATE VIEW vw_tarjetas_por_equipo AS
SELECT e.nombre AS equipo,
       SUM(ej.tarjeta_amarilla) AS total_amarillas,
       SUM(ej.tarjeta_roja) AS total_rojas
FROM estadistica_jugador ej
JOIN jugador j ON ej.id_jugador = j.id_jugador
JOIN equipo e ON j.id_equipo = e.id_equipo
GROUP BY e.nombre
ORDER BY total_rojas DESC, total_amarillas DESC;

CREATE VIEW vw_asistencias_jugador AS
SELECT t.ano_inicio AS temporada_inicio, t.ano_fin AS temporada_fin,
       CONCAT(j.nombre,' ',j.apellido) AS jugador, e.nombre AS equipo, ej.asistencia AS asistencias
FROM estadistica_jugador ej
JOIN jugador j ON ej.id_jugador = j.id_jugador
JOIN equipo e ON j.id_equipo = e.id_equipo
JOIN temporada t ON ej.id_temporada = t.id_temporada
WHERE ej.asistencia > 0
ORDER BY ej.asistencia DESC;



DELIMITER //

CREATE FUNCTION fn_obtener_punto_equipo(p_temporada INT, p_equipo INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_punto INT DEFAULT 0;
    SELECT punto INTO v_punto
    FROM clasificacion
    WHERE id_temporada = p_temporada AND id_equipo = p_equipo
    LIMIT 1;
    RETURN IFNULL(v_punto,0);
END //

CREATE FUNCTION fn_diferencia_de_gol(p_equipo INT, p_temporada INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_diff INT DEFAULT 0;
    SELECT (gol_favor - gol_contra) INTO v_diff
    FROM clasificacion
    WHERE id_equipo = p_equipo AND id_temporada = p_temporada
    LIMIT 1;
    RETURN IFNULL(v_diff,0);
END //

CREATE PROCEDURE sp_equipos_mas_puntos(IN p_puntos_min INT)
BEGIN
    SELECT e.nombre, c.punto
    FROM clasificacion c
    JOIN equipo e ON e.id_equipo = c.id_equipo
    WHERE c.punto >= p_puntos_min
    ORDER BY c.punto DESC;
END //

CREATE PROCEDURE sp_estadisticas_jugador(IN p_jugador_id INT)
BEGIN
    SELECT 
        j.nombre,
        j.apellido,
        e.nombre AS equipo,
        es.gol,
        es.asistencia,
        es.tarjeta_amarilla,
        es.tarjeta_roja
    FROM estadistica_jugador es
    JOIN jugador j ON j.id_jugador = es.id_jugador
    JOIN equipo e ON e.id_equipo = j.id_equipo
    WHERE j.id_jugador = p_jugador_id;
END //

CREATE TRIGGER tr_chequear_gol
BEFORE INSERT ON estadistica_jugador
FOR EACH ROW
BEGIN
    IF NEW.gol < 0 THEN
        SET NEW.gol = 0;
    END IF;
END //

CREATE TRIGGER tr_actualizar_puntuacion
AFTER INSERT ON partido
FOR EACH ROW
BEGIN
    DECLARE equipo1 INT;
    DECLARE equipo2 INT;
    DECLARE g1 INT;
    DECLARE g2 INT;

    SET equipo1 = NEW.id_equipo1;
    SET equipo2 = NEW.id_equipo2;

    -- Extrae los goles del campo resultado (ejemplo "2-1")
    SET g1 = CAST(SUBSTRING_INDEX(NEW.resultado, '-', 1) AS UNSIGNED);
    SET g2 = CAST(SUBSTRING_INDEX(NEW.resultado, '-', -1) AS UNSIGNED);

    IF g1 > g2 THEN
        UPDATE clasificacion SET punto = punto + 3 WHERE id_equipo = equipo1;
    ELSEIF g1 = g2 THEN
        UPDATE clasificacion SET punto = punto + 1 WHERE id_equipo IN (equipo1, equipo2);
    ELSE
        UPDATE clasificacion SET punto = punto + 3 WHERE id_equipo = equipo2;
    END IF;
END //

DELIMITER ;