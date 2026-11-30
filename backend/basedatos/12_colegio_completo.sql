-- YachayKard - Colegio completo de demostración (todos los datos son ficticios)

USE yachaykard_db;
SET SQL_SAFE_UPDATES = 0;

SET @rol_doc = (SELECT id_rol FROM rol WHERE nombre_rol = 'Docente');
SET @rol_aux = (SELECT id_rol FROM rol WHERE nombre_rol = 'Auxiliar');
SET @clave_doc = (SELECT password FROM usuario WHERE username = 'docente');
SET @clave_aux = (SELECT password FROM usuario WHERE username = 'auxiliar');
SET @p1 = (SELECT id_periodo FROM periodo WHERE nombre_periodo = 'I Trimestre');
SET @p2 = (SELECT id_periodo FROM periodo WHERE nombre_periodo = 'II Trimestre');
SET @p3 = (SELECT id_periodo FROM periodo WHERE nombre_periodo = 'III Trimestre');

-- 1. Docentes y auxiliar nuevos (la contraseña Demo2026 se copia de los usuarios de prueba)
INSERT INTO usuario (username, password, id_rol, id_institucion) VALUES
     ('csalas', @clave_doc, @rol_doc, 1),
     ('jhuaman', @clave_doc, @rol_doc, 1),
     ('mccori', @clave_doc, @rol_doc, 1),
     ('rtorres', @clave_doc, @rol_doc, 1),
     ('pvilca', @clave_doc, @rol_doc, 1),
     ('alazo', @clave_doc, @rol_doc, 1),
     ('fgutierrez', @clave_doc, @rol_doc, 1),
     ('eramos', @clave_doc, @rol_doc, 1),
     ('spoma', @clave_doc, @rol_doc, 1),
     ('vaguilar', @clave_doc, @rol_doc, 1),
     ('lbenites', @clave_doc, @rol_doc, 1),
     ('msoto', @clave_aux, @rol_aux, 1);
INSERT INTO docente (dni, nombres, apellidos, especialidad, id_usuario)
SELECT d.dni, d.nombres, d.apellidos, d.especialidad, u.id_usuario
FROM (
SELECT '40100002' dni, 'Carmen Rosa' nombres, 'Salas Huamán' apellidos, 'Comunicación' especialidad, 'csalas' usuario
     UNION ALL SELECT '40100003' dni, 'Jorge Luis' nombres, 'Huamán Quispe' apellidos, 'Matemática' especialidad, 'jhuaman' usuario
     UNION ALL SELECT '40100004' dni, 'María Elena' nombres, 'Ccori Apaza' apellidos, 'Arte y Cultura' especialidad, 'mccori' usuario
     UNION ALL SELECT '40100005' dni, 'Ricardo' nombres, 'Torres Vílchez' apellidos, 'Ciencia y Tecnología' especialidad, 'rtorres' usuario
     UNION ALL SELECT '40100006' dni, 'Patricia' nombres, 'Vilca Romero' apellidos, 'Ciencia y Tecnología' especialidad, 'pvilca' usuario
     UNION ALL SELECT '40100007' dni, 'Ana Lucía' nombres, 'Lazo Medina' apellidos, 'Desarrollo Personal, Ciudadanía y Cívica' especialidad, 'alazo' usuario
     UNION ALL SELECT '40100008' dni, 'Fernando' nombres, 'Gutiérrez Paz' apellidos, 'Ciencias Sociales' especialidad, 'fgutierrez' usuario
     UNION ALL SELECT '40100009' dni, 'Eduardo' nombres, 'Ramos Ticona' apellidos, 'Educación Física' especialidad, 'eramos' usuario
     UNION ALL SELECT '40100010' dni, 'Silvia' nombres, 'Poma Cárdenas' apellidos, 'Educación para el Trabajo' especialidad, 'spoma' usuario
     UNION ALL SELECT '40100011' dni, 'Víctor Hugo' nombres, 'Aguilar Benites' apellidos, 'Educación Religiosa' especialidad, 'vaguilar' usuario
     UNION ALL SELECT '40100012' dni, 'Lorena' nombres, 'Benites Arias' apellidos, 'Inglés' especialidad, 'lbenites' usuario
) d JOIN usuario u ON u.username = d.usuario;
INSERT INTO auxiliar (dni, nombres, apellidos, id_usuario)
SELECT '41200002', 'Miguel Ángel', 'Soto Quispe', id_usuario FROM usuario WHERE username = 'msoto';

-- 2. Grados (si 2° ya fue creado desde la aplicación, no se duplica)
INSERT INTO grado (numero_grado, nivel) SELECT '1°', 'Secundaria' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM grado WHERE numero_grado = '1°' AND nivel = 'Secundaria');
INSERT INTO grado (numero_grado, nivel) SELECT '2°', 'Secundaria' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM grado WHERE numero_grado = '2°' AND nivel = 'Secundaria');
INSERT INTO grado (numero_grado, nivel) SELECT '3°', 'Secundaria' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM grado WHERE numero_grado = '3°' AND nivel = 'Secundaria');
INSERT INTO grado (numero_grado, nivel) SELECT '4°', 'Secundaria' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM grado WHERE numero_grado = '4°' AND nivel = 'Secundaria');
INSERT INTO grado (numero_grado, nivel) SELECT '5°', 'Secundaria' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM grado WHERE numero_grado = '5°' AND nivel = 'Secundaria');

-- 3. Secciones A y B de cada grado, con tutor y auxiliar
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'A', 30, id_grado FROM grado g
WHERE g.numero_grado = '1°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'A');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'B', 30, id_grado FROM grado g
WHERE g.numero_grado = '1°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'B');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'A', 30, id_grado FROM grado g
WHERE g.numero_grado = '2°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'A');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'B', 30, id_grado FROM grado g
WHERE g.numero_grado = '2°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'B');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'A', 30, id_grado FROM grado g
WHERE g.numero_grado = '3°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'A');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'B', 30, id_grado FROM grado g
WHERE g.numero_grado = '3°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'B');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'A', 30, id_grado FROM grado g
WHERE g.numero_grado = '4°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'A');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'B', 30, id_grado FROM grado g
WHERE g.numero_grado = '4°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'B');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'A', 30, id_grado FROM grado g
WHERE g.numero_grado = '5°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'A');
INSERT INTO seccion (letra, aforo, id_grado) SELECT 'B', 30, id_grado FROM grado g
WHERE g.numero_grado = '5°' AND g.nivel = 'Secundaria'
  AND NOT EXISTS (SELECT 1 FROM seccion s WHERE s.id_grado = g.id_grado AND s.letra = 'B');

DROP TEMPORARY TABLE IF EXISTS demo_seccion;
CREATE TEMPORARY TABLE demo_seccion (grado VARCHAR(5), letra CHAR(1), dni_tutor VARCHAR(8), dni_auxiliar VARCHAR(8),
                                     id_seccion INT, PRIMARY KEY (grado, letra));
INSERT INTO demo_seccion (grado, letra, dni_tutor, dni_auxiliar) VALUES
     ('1°', 'A', '40123456', '41234567'),
     ('1°', 'B', '40100002', '41234567'),
     ('2°', 'A', '40100004', '41234567'),
     ('2°', 'B', '40100005', '41234567'),
     ('3°', 'A', '40100003', '41234567'),
     ('3°', 'B', '40100007', '41234567'),
     ('4°', 'A', '40100008', '41200002'),
     ('4°', 'B', '40100006', '41200002'),
     ('5°', 'A', '40100009', '41200002'),
     ('5°', 'B', '40100012', '41200002');
UPDATE demo_seccion ds
JOIN grado g ON g.numero_grado = ds.grado AND g.nivel = 'Secundaria'
JOIN seccion s ON s.id_grado = g.id_grado AND s.letra = ds.letra
SET ds.id_seccion = s.id_seccion;
UPDATE seccion s
JOIN demo_seccion ds ON ds.id_seccion = s.id_seccion
JOIN docente d ON d.dni = ds.dni_tutor
JOIN auxiliar a ON a.dni = ds.dni_auxiliar
SET s.id_docente_tutor = d.id_docente, s.id_auxiliar = a.id_auxiliar;

-- 4. Asignación de cursos 2026: un docente por curso y sección (las asignaciones que ya existen se conservan)
DROP TEMPORARY TABLE IF EXISTS demo_asignacion;
CREATE TEMPORARY TABLE demo_asignacion (grado VARCHAR(5), letra CHAR(1), curso VARCHAR(100), dni_docente VARCHAR(8));
INSERT INTO demo_asignacion VALUES
     ('1°', 'A', 'Matemática', '40123456'),
     ('1°', 'A', 'Comunicación', '40123456'),
     ('1°', 'A', 'Arte y Cultura', '40100004'),
     ('1°', 'A', 'Ciencia y Tecnología', '40100005'),
     ('1°', 'A', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('1°', 'A', 'Ciencias Sociales', '40100008'),
     ('1°', 'A', 'Educación Física', '40100009'),
     ('1°', 'A', 'Educación para el Trabajo', '40100010'),
     ('1°', 'A', 'Educación Religiosa', '40100011'),
     ('1°', 'A', 'Inglés como Lengua Extranjera', '40100012'),
     ('1°', 'A', 'Se desenvuelve en entornos virtuales generados por las TIC', '40123456'),
     ('1°', 'A', 'Gestiona su aprendizaje de manera autónoma', '40123456'),
     ('1°', 'B', 'Matemática', '40123456'),
     ('1°', 'B', 'Comunicación', '40100002'),
     ('1°', 'B', 'Arte y Cultura', '40100004'),
     ('1°', 'B', 'Ciencia y Tecnología', '40100005'),
     ('1°', 'B', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('1°', 'B', 'Ciencias Sociales', '40100008'),
     ('1°', 'B', 'Educación Física', '40100009'),
     ('1°', 'B', 'Educación para el Trabajo', '40100010'),
     ('1°', 'B', 'Educación Religiosa', '40100011'),
     ('1°', 'B', 'Inglés como Lengua Extranjera', '40100012'),
     ('1°', 'B', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100002'),
     ('1°', 'B', 'Gestiona su aprendizaje de manera autónoma', '40100002'),
     ('2°', 'A', 'Matemática', '40123456'),
     ('2°', 'A', 'Comunicación', '40100002'),
     ('2°', 'A', 'Arte y Cultura', '40100004'),
     ('2°', 'A', 'Ciencia y Tecnología', '40100005'),
     ('2°', 'A', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('2°', 'A', 'Ciencias Sociales', '40100008'),
     ('2°', 'A', 'Educación Física', '40100009'),
     ('2°', 'A', 'Educación para el Trabajo', '40100010'),
     ('2°', 'A', 'Educación Religiosa', '40100011'),
     ('2°', 'A', 'Inglés como Lengua Extranjera', '40100012'),
     ('2°', 'A', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100004'),
     ('2°', 'A', 'Gestiona su aprendizaje de manera autónoma', '40100004'),
     ('2°', 'B', 'Matemática', '40123456'),
     ('2°', 'B', 'Comunicación', '40100002'),
     ('2°', 'B', 'Arte y Cultura', '40100004'),
     ('2°', 'B', 'Ciencia y Tecnología', '40100005'),
     ('2°', 'B', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('2°', 'B', 'Ciencias Sociales', '40100008'),
     ('2°', 'B', 'Educación Física', '40100009'),
     ('2°', 'B', 'Educación para el Trabajo', '40100010'),
     ('2°', 'B', 'Educación Religiosa', '40100011'),
     ('2°', 'B', 'Inglés como Lengua Extranjera', '40100012'),
     ('2°', 'B', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100005'),
     ('2°', 'B', 'Gestiona su aprendizaje de manera autónoma', '40100005'),
     ('3°', 'A', 'Matemática', '40100003'),
     ('3°', 'A', 'Comunicación', '40100002'),
     ('3°', 'A', 'Arte y Cultura', '40100004'),
     ('3°', 'A', 'Ciencia y Tecnología', '40100005'),
     ('3°', 'A', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('3°', 'A', 'Ciencias Sociales', '40100008'),
     ('3°', 'A', 'Educación Física', '40100009'),
     ('3°', 'A', 'Educación para el Trabajo', '40100010'),
     ('3°', 'A', 'Educación Religiosa', '40100011'),
     ('3°', 'A', 'Inglés como Lengua Extranjera', '40100012'),
     ('3°', 'A', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100003'),
     ('3°', 'A', 'Gestiona su aprendizaje de manera autónoma', '40100003'),
     ('3°', 'B', 'Matemática', '40100003'),
     ('3°', 'B', 'Comunicación', '40100002'),
     ('3°', 'B', 'Arte y Cultura', '40100004'),
     ('3°', 'B', 'Ciencia y Tecnología', '40100005'),
     ('3°', 'B', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('3°', 'B', 'Ciencias Sociales', '40100008'),
     ('3°', 'B', 'Educación Física', '40100009'),
     ('3°', 'B', 'Educación para el Trabajo', '40100010'),
     ('3°', 'B', 'Educación Religiosa', '40100011'),
     ('3°', 'B', 'Inglés como Lengua Extranjera', '40100012'),
     ('3°', 'B', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100007'),
     ('3°', 'B', 'Gestiona su aprendizaje de manera autónoma', '40100007'),
     ('4°', 'A', 'Matemática', '40100003'),
     ('4°', 'A', 'Comunicación', '40100002'),
     ('4°', 'A', 'Arte y Cultura', '40100004'),
     ('4°', 'A', 'Ciencia y Tecnología', '40100006'),
     ('4°', 'A', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('4°', 'A', 'Ciencias Sociales', '40100008'),
     ('4°', 'A', 'Educación Física', '40100009'),
     ('4°', 'A', 'Educación para el Trabajo', '40100010'),
     ('4°', 'A', 'Educación Religiosa', '40100011'),
     ('4°', 'A', 'Inglés como Lengua Extranjera', '40100012'),
     ('4°', 'A', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100008'),
     ('4°', 'A', 'Gestiona su aprendizaje de manera autónoma', '40100008'),
     ('4°', 'B', 'Matemática', '40100003'),
     ('4°', 'B', 'Comunicación', '40100002'),
     ('4°', 'B', 'Arte y Cultura', '40100004'),
     ('4°', 'B', 'Ciencia y Tecnología', '40100006'),
     ('4°', 'B', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('4°', 'B', 'Ciencias Sociales', '40100008'),
     ('4°', 'B', 'Educación Física', '40100009'),
     ('4°', 'B', 'Educación para el Trabajo', '40100010'),
     ('4°', 'B', 'Educación Religiosa', '40100011'),
     ('4°', 'B', 'Inglés como Lengua Extranjera', '40100012'),
     ('4°', 'B', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100006'),
     ('4°', 'B', 'Gestiona su aprendizaje de manera autónoma', '40100006'),
     ('5°', 'A', 'Matemática', '40100003'),
     ('5°', 'A', 'Comunicación', '40100002'),
     ('5°', 'A', 'Arte y Cultura', '40100004'),
     ('5°', 'A', 'Ciencia y Tecnología', '40100006'),
     ('5°', 'A', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('5°', 'A', 'Ciencias Sociales', '40100008'),
     ('5°', 'A', 'Educación Física', '40100009'),
     ('5°', 'A', 'Educación para el Trabajo', '40100010'),
     ('5°', 'A', 'Educación Religiosa', '40100011'),
     ('5°', 'A', 'Inglés como Lengua Extranjera', '40100012'),
     ('5°', 'A', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100009'),
     ('5°', 'A', 'Gestiona su aprendizaje de manera autónoma', '40100009'),
     ('5°', 'B', 'Matemática', '40100003'),
     ('5°', 'B', 'Comunicación', '40100002'),
     ('5°', 'B', 'Arte y Cultura', '40100004'),
     ('5°', 'B', 'Ciencia y Tecnología', '40100006'),
     ('5°', 'B', 'Desarrollo Personal, Ciudadanía y Cívica', '40100007'),
     ('5°', 'B', 'Ciencias Sociales', '40100008'),
     ('5°', 'B', 'Educación Física', '40100009'),
     ('5°', 'B', 'Educación para el Trabajo', '40100010'),
     ('5°', 'B', 'Educación Religiosa', '40100011'),
     ('5°', 'B', 'Inglés como Lengua Extranjera', '40100012'),
     ('5°', 'B', 'Se desenvuelve en entornos virtuales generados por las TIC', '40100012'),
     ('5°', 'B', 'Gestiona su aprendizaje de manera autónoma', '40100012');
INSERT INTO asignacion_curso (anio_academico, id_docente, id_curso, id_seccion)
SELECT '2026', d.id_docente, c.id_curso, ds.id_seccion
FROM demo_asignacion da
JOIN demo_seccion ds ON ds.grado = da.grado AND ds.letra = da.letra
JOIN curso c ON c.nombre_curso = da.curso
JOIN docente d ON d.dni = da.dni_docente
WHERE NOT EXISTS (SELECT 1 FROM asignacion_curso ac
                  WHERE ac.id_curso = c.id_curso AND ac.id_seccion = ds.id_seccion AND ac.anio_academico = '2026');

-- 5. Apoderados y estudiantes nuevos
INSERT INTO apoderado (dni, nombres, telefono) VALUES
     ('43000001', 'Hugo García Lazo', '989236009'),
     ('43000002', 'Juana Torres Ticona', NULL),
     ('43000003', 'Gladys Apaza Benites', '989616569'),
     ('43000004', 'Alfredo Sánchez Medina', '988137754'),
     ('43000005', 'César Medina Cruz', '989039473'),
     ('43000006', 'Alfredo Espinoza García', '988204296'),
     ('43000007', 'Martha Huanca Apaza', '986161129'),
     ('43000008', 'Elena Villanueva Condori', NULL),
     ('43000009', 'Carmen Medina Apaza', '988829190'),
     ('43000010', 'Raúl Lazo Huanca', '982650441'),
     ('43000011', 'Luis Apaza Lozano', '989038740'),
     ('43000012', 'Norma García Mendoza', '981235427'),
     ('43000013', 'Yolanda Vásquez Huamán', '985505293'),
     ('43000014', 'Yolanda Cárdenas Medina', '983262652'),
     ('43000015', 'Rosa Salazar Ramírez', '986133900'),
     ('43000016', 'Elena Navarro Ticona', '983036298'),
     ('43000017', 'Yolanda Arias Romero', '984914569'),
     ('43000018', 'Rosa Vásquez Huamán', '981808451'),
     ('43000019', 'Martha Mamani Gutiérrez', '989671348'),
     ('43000020', 'Norma Condori Sánchez', '984140674'),
     ('43000021', 'Gladys Salazar Arias', '983015037'),
     ('43000022', 'Juana Gutiérrez Huanca', '987845145'),
     ('43000023', 'Rosa Mamani Aguilar', '984632979'),
     ('43000024', 'Martha Salazar Ramírez', '985424365'),
     ('43000025', 'Luis Flores García', '985643699'),
     ('43000026', 'Marisol Apaza Cruz', '985312449'),
     ('43000027', 'Martha Paredes Aguilar', '988651160'),
     ('43000028', 'Gladys Benites Flores', '988327304'),
     ('43000029', 'Raúl Torres Mamani', '986745925'),
     ('43000030', 'Rosa Torres Arias', '986070765'),
     ('43000031', 'Norma Benites Espinoza', '984078067'),
     ('43000032', 'Luis Lazo Espinoza', NULL),
     ('43000033', 'Hugo Cárdenas Sánchez', '981637682'),
     ('43000034', 'Gladys Romero Flores', '981191416'),
     ('43000035', 'Félix Navarro Palomino', '984900916'),
     ('43000036', 'Luz Aguilar Lazo', '986237740'),
     ('43000037', 'Alfredo Medina Cruz', '983895290'),
     ('43000038', 'Pedro Apaza Mamani', '986145748'),
     ('43000039', 'Luis Ponce Navarro', '983380558'),
     ('43000040', 'Marisol Benites Pariona', '986966953'),
     ('43000041', 'Rosa Cárdenas Mamani', '989640135'),
     ('43000042', 'Carmen Rojas Ponce', '985163351'),
     ('43000043', 'Yolanda Rojas Paredes', '986835100'),
     ('43000044', 'Luz Aguilar Aguilar', '982474161'),
     ('43000045', 'Martha Castillo Lazo', '989274426'),
     ('43000046', 'Raúl Espinoza Cruz', '987402649'),
     ('43000047', 'Juana Lozano Cárdenas', '988456619'),
     ('43000048', 'Alfredo Espinoza Torres', '988685037'),
     ('43000049', 'Luz Cruz Ponce', '988120860'),
     ('43000050', 'Elena Quispe Ramírez', '987956210'),
     ('43000051', 'Pedro Quispe Condori', '984510199'),
     ('43000052', 'Norma Paredes Arias', '983235607'),
     ('43000053', 'Martha Chávez Espinoza', '988898206'),
     ('43000054', 'Gladys Pariona Apaza', NULL),
     ('43000055', 'Elena Huanca Navarro', '987709644'),
     ('43000056', 'Elena Navarro Pariona', '989550241'),
     ('43000057', 'Martha Palomino Chávez', '989858251'),
     ('43000058', 'Carmen Mamani Lozano', '989834490'),
     ('43000059', 'Gladys Ramírez Palomino', '987576703'),
     ('43000060', 'Luis Mendoza Mendoza', '982024716'),
     ('43000061', 'Martha Ramírez Aguilar', '983823508'),
     ('43000062', 'Luz Cruz Ponce', '986044039'),
     ('43000063', 'Norma Huanca Mendoza', '983443532'),
     ('43000064', 'Luis Lozano Ccori', '989297302'),
     ('43000065', 'Walter Lozano Paredes', '988389971'),
     ('43000066', 'Raúl Vásquez Castillo', '984415301'),
     ('43000067', 'César Mamani Salazar', '987682395'),
     ('43000068', 'Pedro Aguilar Mendoza', '987022931'),
     ('43000069', 'Elena Lazo Sánchez', '986803945'),
     ('43000070', 'Juana Condori Huamán', NULL),
     ('43000071', 'Rosa Pariona Cárdenas', '982764176'),
     ('43000072', 'Pedro Mamani Arias', '986618915'),
     ('43000073', 'Óscar Ccori Ccori', '989624957'),
     ('43000074', 'Juana Ticona Pariona', '989100660'),
     ('43000075', 'Rosa Huamán Salazar', '989746793'),
     ('43000076', 'Félix Villanueva Villanueva', '985098937'),
     ('43000077', 'Pedro Arias Apaza', '981609760'),
     ('43000078', 'Alfredo Lazo Huamán', '988834573'),
     ('43000079', 'Rosa Flores Rojas', '981122521'),
     ('43000080', 'Alfredo Apaza Castillo', '989668672'),
     ('43000081', 'Norma Aguilar Huanca', '981527537'),
     ('43000082', 'Rosa Chávez Lazo', '986655464'),
     ('43000083', 'Gladys Huanca Rojas', '983185926'),
     ('43000084', 'Gladys Mendoza Chávez', '982935590'),
     ('43000085', 'Gladys Cruz Navarro', '982396221'),
     ('43000086', 'Carmen Ccori Paredes', '984013854'),
     ('43000087', 'Hugo Romero García', '988909835'),
     ('43000088', 'Félix Ticona Quispe', '983038217'),
     ('43000089', 'Óscar Rojas Ticona', '985989513'),
     ('43000090', 'Luis Pariona García', '981513978'),
     ('43000091', 'Raúl Villanueva Castillo', '984856195'),
     ('43000092', 'Martha Villanueva Paredes', '987342400'),
     ('43000093', 'Marisol Chávez Vásquez', '988222750'),
     ('43000094', 'Marisol Flores Navarro', '985998714'),
     ('43000095', 'Yolanda Navarro Navarro', '986884161'),
     ('43000096', 'Gladys Lozano Ccori', '987340297'),
     ('43000097', 'Luz Ccori Villanueva', '983638985'),
     ('43000098', 'Pedro Ponce Gutiérrez', '988673305'),
     ('43000099', 'Elena Cruz Quispe', '982112667');
INSERT INTO estudiante (dni, nombres, apellidos, fecha_nacimiento, id_apoderado, id_siagie, codigo_estudiante)
SELECT e.dni, e.nombres, e.apellidos, e.nacimiento, a.id_apoderado, e.siagie, e.codigo
FROM (
SELECT '72000001' dni, 'Samuel' nombres, 'García Espinoza' apellidos, '2013-10-15' nacimiento, '43000001' dni_apo, 'S1001' siagie, '00000000010001' codigo
     UNION ALL SELECT '72000002' dni, 'Valeria' nombres, 'Sánchez Torres' apellidos, '2013-11-16' nacimiento, '43000002' dni_apo, 'S1002' siagie, '00000000010002' codigo
     UNION ALL SELECT '72000003' dni, 'Gonzalo' nombres, 'Villanueva Apaza' apellidos, '2013-11-03' nacimiento, '43000003' dni_apo, 'S1003' siagie, '00000000010003' codigo
     UNION ALL SELECT '72000004' dni, 'Nayeli' nombres, 'Sánchez Villanueva' apellidos, '2012-09-26' nacimiento, '43000004' dni_apo, 'S1004' siagie, '00000000010004' codigo
     UNION ALL SELECT '72000005' dni, 'Matías' nombres, 'Medina Villanueva' apellidos, '2012-09-17' nacimiento, '43000005' dni_apo, 'S1005' siagie, '00000000010005' codigo
     UNION ALL SELECT '72000006' dni, 'Víctor' nombres, 'Espinoza Ramírez' apellidos, '2012-08-05' nacimiento, '43000006' dni_apo, 'S1006' siagie, '00000000010006' codigo
     UNION ALL SELECT '72000007' dni, 'Hilda' nombres, 'Torres Huanca' apellidos, '2012-09-26' nacimiento, '43000007' dni_apo, 'S1007' siagie, '00000000010007' codigo
     UNION ALL SELECT '72000008' dni, 'Josué' nombres, 'Pariona Villanueva' apellidos, '2012-03-21' nacimiento, '43000008' dni_apo, 'S1008' siagie, '00000000010008' codigo
     UNION ALL SELECT '72000009' dni, 'Pablo' nombres, 'Arias Medina' apellidos, '2012-09-25' nacimiento, '43000009' dni_apo, 'S1009' siagie, '00000000010009' codigo
     UNION ALL SELECT '72000010' dni, 'Nicolás' nombres, 'Lazo Huamán' apellidos, '2012-08-23' nacimiento, '43000010' dni_apo, 'S1010' siagie, '00000000010010' codigo
     UNION ALL SELECT '72000011' dni, 'Samuel' nombres, 'Apaza Ticona' apellidos, '2012-02-21' nacimiento, '43000011' dni_apo, 'S1011' siagie, '00000000010011' codigo
     UNION ALL SELECT '72000012' dni, 'Paola' nombres, 'Palomino García' apellidos, '2012-02-01' nacimiento, '43000012' dni_apo, 'S1012' siagie, '00000000010012' codigo
     UNION ALL SELECT '72000013' dni, 'Sofía' nombres, 'Sánchez Vásquez' apellidos, '2012-11-25' nacimiento, '43000013' dni_apo, 'S1013' siagie, '00000000010013' codigo
     UNION ALL SELECT '72000014' dni, 'Eduardo' nombres, 'Quispe Cárdenas' apellidos, '2012-09-08' nacimiento, '43000014' dni_apo, 'S1014' siagie, '00000000010014' codigo
     UNION ALL SELECT '72000015' dni, 'Estefany' nombres, 'Navarro Salazar' apellidos, '2012-09-14' nacimiento, '43000015' dni_apo, 'S1015' siagie, '00000000010015' codigo
     UNION ALL SELECT '72000016' dni, 'Sergio' nombres, 'Mamani Navarro' apellidos, '2012-08-15' nacimiento, '43000016' dni_apo, 'S1016' siagie, '00000000010016' codigo
     UNION ALL SELECT '72000017' dni, 'Fabricio' nombres, 'Mendoza Arias' apellidos, '2012-11-23' nacimiento, '43000017' dni_apo, 'S1017' siagie, '00000000010017' codigo
     UNION ALL SELECT '72000018' dni, 'Milagros' nombres, 'Huamán Vásquez' apellidos, '2012-08-28' nacimiento, '43000018' dni_apo, 'S1018' siagie, '00000000010018' codigo
     UNION ALL SELECT '72000019' dni, 'Gonzalo' nombres, 'Pariona Mamani' apellidos, '2012-03-06' nacimiento, '43000019' dni_apo, 'S1019' siagie, '00000000010019' codigo
     UNION ALL SELECT '72000020' dni, 'Fabricio' nombres, 'Benites Condori' apellidos, '2012-06-06' nacimiento, '43000020' dni_apo, 'S1020' siagie, '00000000010020' codigo
     UNION ALL SELECT '72000021' dni, 'Paola' nombres, 'Cruz Salazar' apellidos, '2012-09-26' nacimiento, '43000021' dni_apo, 'S1021' siagie, '00000000010021' codigo
     UNION ALL SELECT '72000022' dni, 'Iván' nombres, 'García Gutiérrez' apellidos, '2012-09-26' nacimiento, '43000022' dni_apo, 'S1022' siagie, '00000000010022' codigo
     UNION ALL SELECT '72000023' dni, 'Franco' nombres, 'Chávez Mamani' apellidos, '2012-02-20' nacimiento, '43000023' dni_apo, 'S1023' siagie, '00000000010023' codigo
     UNION ALL SELECT '72000024' dni, 'Tomás' nombres, 'Gutiérrez Salazar' apellidos, '2012-02-14' nacimiento, '43000024' dni_apo, 'S1024' siagie, '00000000010024' codigo
     UNION ALL SELECT '72000025' dni, 'Zoe' nombres, 'Flores Aguilar' apellidos, '2012-10-27' nacimiento, '43000025' dni_apo, 'S1025' siagie, '00000000010025' codigo
     UNION ALL SELECT '72000026' dni, 'Karla' nombres, 'Castillo Apaza' apellidos, '2012-07-01' nacimiento, '43000026' dni_apo, 'S1026' siagie, '00000000010026' codigo
     UNION ALL SELECT '72000027' dni, 'Hilda' nombres, 'Mamani Paredes' apellidos, '2012-10-21' nacimiento, '43000027' dni_apo, 'S1027' siagie, '00000000010027' codigo
     UNION ALL SELECT '72000028' dni, 'Samuel' nombres, 'Apaza Benites' apellidos, '2011-01-10' nacimiento, '43000028' dni_apo, 'S1028' siagie, '00000000010028' codigo
     UNION ALL SELECT '72000029' dni, 'Jorge' nombres, 'Torres Paredes' apellidos, '2011-04-18' nacimiento, '43000029' dni_apo, 'S1029' siagie, '00000000010029' codigo
     UNION ALL SELECT '72000030' dni, 'Daniela' nombres, 'Castillo Torres' apellidos, '2011-01-14' nacimiento, '43000030' dni_apo, 'S1030' siagie, '00000000010030' codigo
     UNION ALL SELECT '72000031' dni, 'Leonardo' nombres, 'Cruz Benites' apellidos, '2011-09-01' nacimiento, '43000031' dni_apo, 'S1031' siagie, '00000000010031' codigo
     UNION ALL SELECT '72000032' dni, 'Tomás' nombres, 'Lazo Villanueva' apellidos, '2011-05-18' nacimiento, '43000032' dni_apo, 'S1032' siagie, '00000000010032' codigo
     UNION ALL SELECT '72000033' dni, 'Ingrid' nombres, 'Cárdenas Ramírez' apellidos, '2011-11-28' nacimiento, '43000033' dni_apo, 'S1033' siagie, '00000000010033' codigo
     UNION ALL SELECT '72000034' dni, 'Samuel' nombres, 'Apaza Romero' apellidos, '2011-11-08' nacimiento, '43000034' dni_apo, 'S1034' siagie, '00000000010034' codigo
     UNION ALL SELECT '72000035' dni, 'Hilda' nombres, 'Navarro Mendoza' apellidos, '2011-09-27' nacimiento, '43000035' dni_apo, 'S1035' siagie, '00000000010035' codigo
     UNION ALL SELECT '72000036' dni, 'Gabriela' nombres, 'Palomino Aguilar' apellidos, '2011-04-06' nacimiento, '43000036' dni_apo, 'S1036' siagie, '00000000010036' codigo
     UNION ALL SELECT '72000037' dni, 'Eduardo' nombres, 'Medina Quispe' apellidos, '2011-02-10' nacimiento, '43000037' dni_apo, 'S1037' siagie, '00000000010037' codigo
     UNION ALL SELECT '72000038' dni, 'Brisa' nombres, 'Apaza Ramírez' apellidos, '2011-10-02' nacimiento, '43000038' dni_apo, 'S1038' siagie, '00000000010038' codigo
     UNION ALL SELECT '72000039' dni, 'Marco' nombres, 'Ponce Arias' apellidos, '2011-12-13' nacimiento, '43000039' dni_apo, 'S1039' siagie, '00000000010039' codigo
     UNION ALL SELECT '72000040' dni, 'Leonardo' nombres, 'Ramírez Benites' apellidos, '2011-09-06' nacimiento, '43000040' dni_apo, 'S1040' siagie, '00000000010040' codigo
     UNION ALL SELECT '72000041' dni, 'Alonso' nombres, 'Chávez Cárdenas' apellidos, '2011-11-23' nacimiento, '43000041' dni_apo, 'S1041' siagie, '00000000010041' codigo
     UNION ALL SELECT '72000042' dni, 'Alonso' nombres, 'Palomino Rojas' apellidos, '2011-03-04' nacimiento, '43000042' dni_apo, 'S1042' siagie, '00000000010042' codigo
     UNION ALL SELECT '72000043' dni, 'Rodrigo' nombres, 'García Rojas' apellidos, '2011-08-16' nacimiento, '43000043' dni_apo, 'S1043' siagie, '00000000010043' codigo
     UNION ALL SELECT '72000044' dni, 'Rocío' nombres, 'Ccori Aguilar' apellidos, '2011-08-25' nacimiento, '43000044' dni_apo, 'S1044' siagie, '00000000010044' codigo
     UNION ALL SELECT '72000045' dni, 'Dayana' nombres, 'Espinoza Castillo' apellidos, '2011-07-11' nacimiento, '43000045' dni_apo, 'S1045' siagie, '00000000010045' codigo
     UNION ALL SELECT '72000046' dni, 'Olenka' nombres, 'Espinoza Aguilar' apellidos, '2011-04-05' nacimiento, '43000046' dni_apo, 'S1046' siagie, '00000000010046' codigo
     UNION ALL SELECT '72000047' dni, 'Tatiana' nombres, 'Ramírez Lozano' apellidos, '2011-05-05' nacimiento, '43000047' dni_apo, 'S1047' siagie, '00000000010047' codigo
     UNION ALL SELECT '72000048' dni, 'Iván' nombres, 'Espinoza Romero' apellidos, '2011-11-13' nacimiento, '43000048' dni_apo, 'S1048' siagie, '00000000010048' codigo
     UNION ALL SELECT '72000049' dni, 'Sofía' nombres, 'Romero Cruz' apellidos, '2011-06-21' nacimiento, '43000049' dni_apo, 'S1049' siagie, '00000000010049' codigo
     UNION ALL SELECT '72000050' dni, 'Milagros' nombres, 'Chávez Quispe' apellidos, '2011-08-28' nacimiento, '43000050' dni_apo, 'S1050' siagie, '00000000010050' codigo
     UNION ALL SELECT '72000051' dni, 'Kevin' nombres, 'Quispe Huamán' apellidos, '2011-08-17' nacimiento, '43000051' dni_apo, 'S1051' siagie, '00000000010051' codigo
     UNION ALL SELECT '72000052' dni, 'Gonzalo' nombres, 'Castillo Paredes' apellidos, '2010-02-01' nacimiento, '43000052' dni_apo, 'S1052' siagie, '00000000010052' codigo
     UNION ALL SELECT '72000053' dni, 'Nayeli' nombres, 'Huamán Chávez' apellidos, '2010-11-22' nacimiento, '43000053' dni_apo, 'S1053' siagie, '00000000010053' codigo
     UNION ALL SELECT '72000054' dni, 'Lucía' nombres, 'Cárdenas Pariona' apellidos, '2010-08-05' nacimiento, '43000054' dni_apo, 'S1054' siagie, '00000000010054' codigo
     UNION ALL SELECT '72000055' dni, 'Lucía' nombres, 'Apaza Huanca' apellidos, '2010-05-07' nacimiento, '43000055' dni_apo, 'S1055' siagie, '00000000010055' codigo
     UNION ALL SELECT '72000056' dni, 'Nicolás' nombres, 'Rojas Navarro' apellidos, '2010-09-20' nacimiento, '43000056' dni_apo, 'S1056' siagie, '00000000010056' codigo
     UNION ALL SELECT '72000057' dni, 'Karla' nombres, 'Romero Palomino' apellidos, '2010-09-28' nacimiento, '43000057' dni_apo, 'S1057' siagie, '00000000010057' codigo
     UNION ALL SELECT '72000058' dni, 'Daniela' nombres, 'Gutiérrez Mamani' apellidos, '2010-03-17' nacimiento, '43000058' dni_apo, 'S1058' siagie, '00000000010058' codigo
     UNION ALL SELECT '72000059' dni, 'Ingrid' nombres, 'Medina Ramírez' apellidos, '2010-09-20' nacimiento, '43000059' dni_apo, 'S1059' siagie, '00000000010059' codigo
     UNION ALL SELECT '72000060' dni, 'Gonzalo' nombres, 'Mendoza Lazo' apellidos, '2010-11-28' nacimiento, '43000060' dni_apo, 'S1060' siagie, '00000000010060' codigo
     UNION ALL SELECT '72000061' dni, 'Jimena' nombres, 'Chávez Ramírez' apellidos, '2010-03-23' nacimiento, '43000061' dni_apo, 'S1061' siagie, '00000000010061' codigo
     UNION ALL SELECT '72000062' dni, 'Fiorella' nombres, 'Mendoza Cruz' apellidos, '2010-04-17' nacimiento, '43000062' dni_apo, 'S1062' siagie, '00000000010062' codigo
     UNION ALL SELECT '72000063' dni, 'Sofía' nombres, 'Sánchez Huanca' apellidos, '2010-12-17' nacimiento, '43000063' dni_apo, 'S1063' siagie, '00000000010063' codigo
     UNION ALL SELECT '72000064' dni, 'Carlos' nombres, 'Lozano Vásquez' apellidos, '2010-04-12' nacimiento, '43000064' dni_apo, 'S1064' siagie, '00000000010064' codigo
     UNION ALL SELECT '72000065' dni, 'Nayeli' nombres, 'Lozano Huanca' apellidos, '2010-09-20' nacimiento, '43000065' dni_apo, 'S1065' siagie, '00000000010065' codigo
     UNION ALL SELECT '72000066' dni, 'Gabriela' nombres, 'Vásquez Torres' apellidos, '2010-11-14' nacimiento, '43000066' dni_apo, 'S1066' siagie, '00000000010066' codigo
     UNION ALL SELECT '72000067' dni, 'Nayeli' nombres, 'Mamani Lazo' apellidos, '2010-01-16' nacimiento, '43000067' dni_apo, 'S1067' siagie, '00000000010067' codigo
     UNION ALL SELECT '72000068' dni, 'Iván' nombres, 'Aguilar Medina' apellidos, '2010-08-13' nacimiento, '43000068' dni_apo, 'S1068' siagie, '00000000010068' codigo
     UNION ALL SELECT '72000069' dni, 'Víctor' nombres, 'Flores Lazo' apellidos, '2010-09-27' nacimiento, '43000069' dni_apo, 'S1069' siagie, '00000000010069' codigo
     UNION ALL SELECT '72000070' dni, 'Samuel' nombres, 'García Condori' apellidos, '2010-08-19' nacimiento, '43000070' dni_apo, 'S1070' siagie, '00000000010070' codigo
     UNION ALL SELECT '72000071' dni, 'Yesenia' nombres, 'Huanca Pariona' apellidos, '2010-07-03' nacimiento, '43000071' dni_apo, 'S1071' siagie, '00000000010071' codigo
     UNION ALL SELECT '72000072' dni, 'Ingrid' nombres, 'Mamani Huamán' apellidos, '2010-12-05' nacimiento, '43000072' dni_apo, 'S1072' siagie, '00000000010072' codigo
     UNION ALL SELECT '72000073' dni, 'Paola' nombres, 'Ccori Cárdenas' apellidos, '2010-06-14' nacimiento, '43000073' dni_apo, 'S1073' siagie, '00000000010073' codigo
     UNION ALL SELECT '72000074' dni, 'Hilda' nombres, 'Chávez Ticona' apellidos, '2010-09-01' nacimiento, '43000074' dni_apo, 'S1074' siagie, '00000000010074' codigo
     UNION ALL SELECT '72000075' dni, 'Gabriela' nombres, 'Benites Huamán' apellidos, '2010-06-09' nacimiento, '43000075' dni_apo, 'S1075' siagie, '00000000010075' codigo
     UNION ALL SELECT '72000076' dni, 'Pablo' nombres, 'Villanueva Torres' apellidos, '2009-04-02' nacimiento, '43000076' dni_apo, 'S1076' siagie, '00000000010076' codigo
     UNION ALL SELECT '72000077' dni, 'Fiorella' nombres, 'Arias Condori' apellidos, '2009-04-23' nacimiento, '43000077' dni_apo, 'S1077' siagie, '00000000010077' codigo
     UNION ALL SELECT '72000078' dni, 'Josué' nombres, 'Lazo Torres' apellidos, '2009-09-21' nacimiento, '43000078' dni_apo, 'S1078' siagie, '00000000010078' codigo
     UNION ALL SELECT '72000079' dni, 'Gonzalo' nombres, 'Pariona Flores' apellidos, '2009-05-20' nacimiento, '43000079' dni_apo, 'S1079' siagie, '00000000010079' codigo
     UNION ALL SELECT '72000080' dni, 'Rodrigo' nombres, 'Apaza Rojas' apellidos, '2009-10-18' nacimiento, '43000080' dni_apo, 'S1080' siagie, '00000000010080' codigo
     UNION ALL SELECT '72000081' dni, 'Brenda' nombres, 'Ponce Aguilar' apellidos, '2009-01-14' nacimiento, '43000081' dni_apo, 'S1081' siagie, '00000000010081' codigo
     UNION ALL SELECT '72000082' dni, 'Camila' nombres, 'Ticona Chávez' apellidos, '2009-07-09' nacimiento, '43000082' dni_apo, 'S1082' siagie, '00000000010082' codigo
     UNION ALL SELECT '72000083' dni, 'Andrés' nombres, 'Castillo Huanca' apellidos, '2009-10-28' nacimiento, '43000083' dni_apo, 'S1083' siagie, '00000000010083' codigo
     UNION ALL SELECT '72000084' dni, 'Héctor' nombres, 'Pariona Mendoza' apellidos, '2009-03-01' nacimiento, '43000084' dni_apo, 'S1084' siagie, '00000000010084' codigo
     UNION ALL SELECT '72000085' dni, 'Carlos' nombres, 'Medina Cruz' apellidos, '2009-12-22' nacimiento, '43000085' dni_apo, 'S1085' siagie, '00000000010085' codigo
     UNION ALL SELECT '72000086' dni, 'Andrés' nombres, 'Apaza Ccori' apellidos, '2009-05-24' nacimiento, '43000086' dni_apo, 'S1086' siagie, '00000000010086' codigo
     UNION ALL SELECT '72000087' dni, 'Alonso' nombres, 'Romero Chávez' apellidos, '2009-03-20' nacimiento, '43000087' dni_apo, 'S1087' siagie, '00000000010087' codigo
     UNION ALL SELECT '72000088' dni, 'Alonso' nombres, 'Ticona Salazar' apellidos, '2009-02-08' nacimiento, '43000088' dni_apo, 'S1088' siagie, '00000000010088' codigo
     UNION ALL SELECT '72000089' dni, 'Pablo' nombres, 'Rojas Benites' apellidos, '2009-05-15' nacimiento, '43000089' dni_apo, 'S1089' siagie, '00000000010089' codigo
     UNION ALL SELECT '72000090' dni, 'Nicolás' nombres, 'Pariona Salazar' apellidos, '2009-04-07' nacimiento, '43000090' dni_apo, 'S1090' siagie, '00000000010090' codigo
     UNION ALL SELECT '72000091' dni, 'Jorge' nombres, 'Villanueva Espinoza' apellidos, '2009-07-05' nacimiento, '43000091' dni_apo, 'S1091' siagie, '00000000010091' codigo
     UNION ALL SELECT '72000092' dni, 'Andrés' nombres, 'Ponce Villanueva' apellidos, '2009-12-09' nacimiento, '43000092' dni_apo, 'S1092' siagie, '00000000010092' codigo
     UNION ALL SELECT '72000093' dni, 'Olenka' nombres, 'Ccori Chávez' apellidos, '2009-11-19' nacimiento, '43000093' dni_apo, 'S1093' siagie, '00000000010093' codigo
     UNION ALL SELECT '72000094' dni, 'Milagros' nombres, 'Medina Flores' apellidos, '2009-07-08' nacimiento, '43000094' dni_apo, 'S1094' siagie, '00000000010094' codigo
     UNION ALL SELECT '72000095' dni, 'Andrés' nombres, 'Ponce Navarro' apellidos, '2009-07-17' nacimiento, '43000095' dni_apo, 'S1095' siagie, '00000000010095' codigo
     UNION ALL SELECT '72000096' dni, 'Nayeli' nombres, 'Arias Lozano' apellidos, '2009-06-28' nacimiento, '43000096' dni_apo, 'S1096' siagie, '00000000010096' codigo
     UNION ALL SELECT '72000097' dni, 'Alonso' nombres, 'García Ccori' apellidos, '2009-07-17' nacimiento, '43000097' dni_apo, 'S1097' siagie, '00000000010097' codigo
     UNION ALL SELECT '72000098' dni, 'Abigail' nombres, 'Ponce Sánchez' apellidos, '2009-10-12' nacimiento, '43000098' dni_apo, 'S1098' siagie, '00000000010098' codigo
     UNION ALL SELECT '72000099' dni, 'Andrés' nombres, 'García Cruz' apellidos, '2009-06-22' nacimiento, '43000099' dni_apo, 'S1099' siagie, '00000000010099' codigo
) e JOIN apoderado a ON a.dni = e.dni_apo;

DROP TEMPORARY TABLE IF EXISTS demo_perfil;
CREATE TEMPORARY TABLE demo_perfil (dni VARCHAR(8) PRIMARY KEY, grado VARCHAR(5), letra CHAR(1), perfil VARCHAR(10),
                                    id_estudiante INT, id_seccion INT, id_auxiliar INT);
INSERT INTO demo_perfil (dni, grado, letra, perfil) VALUES
     ('72000001', '1°', 'B', 'faltas'),
     ('72000002', '1°', 'B', 'regular'),
     ('72000003', '1°', 'B', 'bueno'),
     ('72000004', '2°', 'A', 'notas'),
     ('72000005', '2°', 'A', 'regular'),
     ('72000006', '2°', 'A', 'bueno'),
     ('72000007', '2°', 'A', 'regular'),
     ('72000008', '2°', 'A', 'faltas'),
     ('72000009', '2°', 'A', 'bueno'),
     ('72000010', '2°', 'A', 'bueno'),
     ('72000011', '2°', 'A', 'bueno'),
     ('72000012', '2°', 'A', 'regular'),
     ('72000013', '2°', 'A', 'bueno'),
     ('72000014', '2°', 'A', 'bueno'),
     ('72000015', '2°', 'A', 'riesgo'),
     ('72000016', '2°', 'B', 'notas'),
     ('72000017', '2°', 'B', 'bueno'),
     ('72000018', '2°', 'B', 'bueno'),
     ('72000019', '2°', 'B', 'bueno'),
     ('72000020', '2°', 'B', 'faltas'),
     ('72000021', '2°', 'B', 'regular'),
     ('72000022', '2°', 'B', 'bueno'),
     ('72000023', '2°', 'B', 'riesgo'),
     ('72000024', '2°', 'B', 'bueno'),
     ('72000025', '2°', 'B', 'regular'),
     ('72000026', '2°', 'B', 'bueno'),
     ('72000027', '2°', 'B', 'regular'),
     ('72000028', '3°', 'A', 'bueno'),
     ('72000029', '3°', 'A', 'riesgo'),
     ('72000030', '3°', 'A', 'regular'),
     ('72000031', '3°', 'A', 'bueno'),
     ('72000032', '3°', 'A', 'regular'),
     ('72000033', '3°', 'A', 'bueno'),
     ('72000034', '3°', 'A', 'bueno'),
     ('72000035', '3°', 'A', 'bueno'),
     ('72000036', '3°', 'A', 'regular'),
     ('72000037', '3°', 'A', 'bueno'),
     ('72000038', '3°', 'A', 'faltas'),
     ('72000039', '3°', 'A', 'notas'),
     ('72000040', '3°', 'B', 'regular'),
     ('72000041', '3°', 'B', 'bueno'),
     ('72000042', '3°', 'B', 'bueno'),
     ('72000043', '3°', 'B', 'regular'),
     ('72000044', '3°', 'B', 'bueno'),
     ('72000045', '3°', 'B', 'notas'),
     ('72000046', '3°', 'B', 'riesgo'),
     ('72000047', '3°', 'B', 'bueno'),
     ('72000048', '3°', 'B', 'faltas'),
     ('72000049', '3°', 'B', 'bueno'),
     ('72000050', '3°', 'B', 'regular'),
     ('72000051', '3°', 'B', 'bueno'),
     ('72000052', '4°', 'A', 'bueno'),
     ('72000053', '4°', 'A', 'regular'),
     ('72000054', '4°', 'A', 'regular'),
     ('72000055', '4°', 'A', 'regular'),
     ('72000056', '4°', 'A', 'notas'),
     ('72000057', '4°', 'A', 'bueno'),
     ('72000058', '4°', 'A', 'riesgo'),
     ('72000059', '4°', 'A', 'bueno'),
     ('72000060', '4°', 'A', 'bueno'),
     ('72000061', '4°', 'A', 'bueno'),
     ('72000062', '4°', 'A', 'faltas'),
     ('72000063', '4°', 'A', 'bueno'),
     ('72000064', '4°', 'B', 'notas'),
     ('72000065', '4°', 'B', 'bueno'),
     ('72000066', '4°', 'B', 'regular'),
     ('72000067', '4°', 'B', 'bueno'),
     ('72000068', '4°', 'B', 'regular'),
     ('72000069', '4°', 'B', 'bueno'),
     ('72000070', '4°', 'B', 'bueno'),
     ('72000071', '4°', 'B', 'bueno'),
     ('72000072', '4°', 'B', 'faltas'),
     ('72000073', '4°', 'B', 'riesgo'),
     ('72000074', '4°', 'B', 'regular'),
     ('72000075', '4°', 'B', 'bueno'),
     ('72000076', '5°', 'A', 'bueno'),
     ('72000077', '5°', 'A', 'bueno'),
     ('72000078', '5°', 'A', 'regular'),
     ('72000079', '5°', 'A', 'regular'),
     ('72000080', '5°', 'A', 'riesgo'),
     ('72000081', '5°', 'A', 'notas'),
     ('72000082', '5°', 'A', 'bueno'),
     ('72000083', '5°', 'A', 'bueno'),
     ('72000084', '5°', 'A', 'bueno'),
     ('72000085', '5°', 'A', 'bueno'),
     ('72000086', '5°', 'A', 'faltas'),
     ('72000087', '5°', 'A', 'regular'),
     ('72000088', '5°', 'B', 'bueno'),
     ('72000089', '5°', 'B', 'regular'),
     ('72000090', '5°', 'B', 'bueno'),
     ('72000091', '5°', 'B', 'bueno'),
     ('72000092', '5°', 'B', 'bueno'),
     ('72000093', '5°', 'B', 'bueno'),
     ('72000094', '5°', 'B', 'faltas'),
     ('72000095', '5°', 'B', 'riesgo'),
     ('72000096', '5°', 'B', 'bueno'),
     ('72000097', '5°', 'B', 'regular'),
     ('72000098', '5°', 'B', 'notas'),
     ('72000099', '5°', 'B', 'regular'),
     ('71234501', NULL, NULL, 'bueno'),
     ('71234502', NULL, NULL, 'regular'),
     ('71234503', NULL, NULL, 'bueno'),
     ('71234504', NULL, NULL, 'riesgo'),
     ('71234505', NULL, NULL, 'bueno'),
     ('71234506', NULL, NULL, 'regular'),
     ('71234507', NULL, NULL, 'bueno'),
     ('71234508', NULL, NULL, 'regular'),
     ('71234509', NULL, NULL, 'riesgo'),
     ('71234510', NULL, NULL, 'bueno'),
     ('71234511', NULL, NULL, 'regular'),
     ('71234512', NULL, NULL, 'bueno'),
     ('71234513', NULL, NULL, 'riesgo'),
     ('71234514', NULL, NULL, 'bueno'),
     ('71234515', NULL, NULL, 'regular'),
     ('71234516', NULL, NULL, 'bueno'),
     ('71234517', NULL, NULL, 'bueno'),
     ('71234518', NULL, NULL, 'regular'),
     ('71234519', NULL, NULL, 'bueno'),
     ('71234520', NULL, NULL, 'riesgo'),
     ('71234521', NULL, NULL, 'bueno'),
     ('71234522', NULL, NULL, 'regular'),
     ('71234523', NULL, NULL, 'bueno'),
     ('71234524', NULL, NULL, 'bueno');

-- Matrícula 2026 de los estudiantes nuevos
INSERT INTO matricula (fecha_matricula, anio_lectivo, estado, id_estudiante, id_seccion)
SELECT '2026-03-02', '2026', 'Activa', e.id_estudiante, ds.id_seccion
FROM demo_perfil p
JOIN estudiante e ON e.dni = p.dni
JOIN demo_seccion ds ON ds.grado = p.grado AND ds.letra = p.letra;

-- Sección y auxiliar de cada estudiante activo (nuevos y existentes)
UPDATE demo_perfil p
JOIN estudiante e ON e.dni = p.dni
JOIN matricula m ON m.id_estudiante = e.id_estudiante AND m.anio_lectivo = '2026' AND m.estado = 'Activa'
JOIN seccion s ON s.id_seccion = m.id_seccion
SET p.id_estudiante = e.id_estudiante, p.id_seccion = s.id_seccion, p.id_auxiliar = s.id_auxiliar;
DELETE FROM demo_perfil WHERE id_estudiante IS NULL;

-- 6. Calificaciones de todos los cursos asignados: mayo (I), agosto (II), octubre y noviembre (III).
--    INSERT IGNORE conserva las notas que ya existen (scripts 07 y 11).
INSERT IGNORE INTO calificacion (id_estudiante, id_competencia, id_periodo, mes, nivel_mensual,
                                 fortaleza, debilidad, conclusion_descriptiva)
SELECT n.id_estudiante, n.id_competencia, n.id_periodo, n.mes, n.nivel,
       CASE WHEN n.nivel IN ('AD', 'A') THEN 'Resuelve las actividades con autonomía' END,
       CASE WHEN n.nivel IN ('B', 'C') THEN 'Requiere acompañamiento para completar las actividades' END,
       CONCAT('El estudiante alcanzó el nivel ', n.nivel, ' en ', n.descripcion,
              CASE WHEN n.nivel IN ('AD', 'A') THEN '. Resuelve las actividades con autonomía.'
                   ELSE '. Requiere acompañamiento para completar las actividades.' END)
FROM (
    SELECT p.id_estudiante, k.id_competencia, k.descripcion, t.id_periodo, t.mes,
           CASE
               WHEN p.perfil = 'bueno' THEN IF(MOD(p.id_estudiante + k.id_competencia + t.mes, 3) = 0, 'AD', 'A')
               WHEN p.perfil IN ('regular', 'faltas') THEN IF(MOD(p.id_estudiante + k.id_competencia + t.mes, 3) = 0, 'A', 'B')
               WHEN c.nombre_curso IN ('Matemática', 'Comunicación', 'Ciencia y Tecnología') AND t.id_periodo = @p3 THEN 'C'
               ELSE IF(MOD(p.id_estudiante + k.id_competencia + t.mes, 2) = 0, 'C', 'B')
           END AS nivel
    FROM demo_perfil p
    JOIN asignacion_curso ac ON ac.id_seccion = p.id_seccion AND ac.anio_academico = '2026'
    JOIN curso c ON c.id_curso = ac.id_curso
    JOIN competencia k ON k.id_curso = c.id_curso
    JOIN (SELECT @p1 AS id_periodo, 5 AS mes
          UNION ALL SELECT @p2, 8
          UNION ALL SELECT @p3, 10
          UNION ALL SELECT @p3, 11) t
) n;

-- 7. Cierre de los trimestres I y II (permite exportar cualquier sección a RegNotas)
INSERT IGNORE INTO reporte_cierre (fecha_generacion, estado, nivel_final, id_estudiante,
                                   id_competencia, id_periodo, conclusion_descriptiva)
SELECT pe.fecha_fin, 'Cerrado', c.nivel_mensual, c.id_estudiante, c.id_competencia, c.id_periodo,
       c.conclusion_descriptiva
FROM calificacion c
JOIN periodo pe ON pe.id_periodo = c.id_periodo
WHERE c.id_periodo IN (@p1, @p2)
  AND c.mes = (SELECT MAX(c2.mes) FROM calificacion c2
               WHERE c2.id_estudiante = c.id_estudiante
                 AND c2.id_competencia = c.id_competencia
                 AND c2.id_periodo = c.id_periodo);

-- 8. Asistencia de los últimos 35 días hábiles (sin hoy), registrada por el auxiliar de cada sección.
--    INSERT IGNORE conserva la asistencia que ya existe.
INSERT IGNORE INTO asistencia (fecha, estado, id_estudiante, id_auxiliar, id_justificacion)
WITH RECURSIVE dias (n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM dias WHERE n < 35
)
SELECT DATE_SUB(CURDATE(), INTERVAL d.n DAY),
       CASE
           WHEN p.perfil IN ('bueno', 'notas') THEN IF(MOD(p.id_estudiante * 3 + d.n, 17) = 0, 'Tardanza', 'Presente')
           WHEN p.perfil = 'regular' THEN CASE WHEN MOD(p.id_estudiante + d.n, 11) = 0 THEN 'Falta'
                                               WHEN MOD(p.id_estudiante + d.n, 7) = 0 THEN 'Tardanza'
                                               ELSE 'Presente' END
           ELSE CASE WHEN d.n <= 10 THEN IF(MOD(p.id_estudiante + d.n, 4) = 0, 'Tardanza', 'Falta')
                     WHEN MOD(p.id_estudiante + d.n, 3) = 0 THEN 'Falta'
                     ELSE 'Presente' END
       END,
       p.id_estudiante, p.id_auxiliar, NULL
FROM demo_perfil p
CROSS JOIN dias d
WHERE p.id_auxiliar IS NOT NULL
  AND DAYOFWEEK(DATE_SUB(CURDATE(), INTERVAL d.n DAY)) NOT IN (1, 7);

-- 9. Justificaciones de un día: la falta más reciente de los estudiantes nuevos con perfil regular
INSERT INTO justificacion (fecha_inicio, fecha_fin, motivo, evidencia, id_estudiante, id_usuario)
SELECT MAX(a.fecha), MAX(a.fecha),
       IF(MOD(a.id_estudiante, 2) = 0, 'Cita médica', 'Trámite familiar'), NULL,
       a.id_estudiante, (SELECT id_usuario FROM usuario WHERE username = 'auxiliar')
FROM asistencia a
JOIN demo_perfil p ON p.id_estudiante = a.id_estudiante AND p.perfil = 'regular' AND p.grado IS NOT NULL
WHERE a.estado = 'Falta' AND a.id_justificacion IS NULL
GROUP BY a.id_estudiante;

UPDATE asistencia a
JOIN justificacion j ON j.id_estudiante = a.id_estudiante
                    AND a.fecha BETWEEN j.fecha_inicio AND j.fecha_fin
SET a.id_justificacion = j.id_justificacion
WHERE a.estado = 'Falta' AND a.id_justificacion IS NULL;

-- 10. Incidencias de los últimos 30 días en todas las secciones (las graves quedan marcadas para SíseVe).
--     Las registra el tutor de la sección.
INSERT INTO incidencia (fecha_hora, descripcion, id_estudiante, id_tipo_incidencia, gravedad,
                        accion_tomada, id_usuario, id_curso, requiere_siseve)
SELECT TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL i.dias DAY), i.hora), i.descripcion, e.id_estudiante,
       t.id_tipo_incidencia, i.gravedad, i.accion, d.id_usuario, NULL, i.siseve
FROM (
SELECT '72000001' dni, 15 dias, '08:10:00' hora, 'Asistió sin la casaca del uniforme.' descripcion, 'Uniforme incompleto' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '1°' grado, 'B' letra
     UNION ALL SELECT '72000004' dni, 21 dias, '12:30:00' hora, 'Llegó tarde a la primera hora sin justificación.' descripcion, 'Tardanza' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '2°' grado, 'A' letra
     UNION ALL SELECT '72000005' dni, 7 dias, '12:30:00' hora, 'No presentó el material de trabajo por tercera vez.' descripcion, 'Otra' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '2°' grado, 'A' letra
     UNION ALL SELECT '72000008' dni, 28 dias, '10:20:00' hora, 'Respondió de forma irrespetuosa al docente.' descripcion, 'Falta de respeto' tipo, 'Moderada' gravedad, 'Derivación a tutoría' accion, 0 siseve, '2°' grado, 'A' letra
     UNION ALL SELECT '72000015' dni, 11 dias, '12:30:00' hora, 'Golpeó a un compañero durante el recreo.' descripcion, 'Agresión física' tipo, 'Grave' gravedad, 'Citación al apoderado' accion, 1 siseve, '2°' grado, 'A' letra
     UNION ALL SELECT '72000016' dni, 4 dias, '11:45:00' hora, 'Asistió sin la casaca del uniforme.' descripcion, 'Uniforme incompleto' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '2°' grado, 'B' letra
     UNION ALL SELECT '72000020' dni, 12 dias, '10:20:00' hora, 'Llegó tarde a la primera hora sin justificación.' descripcion, 'Tardanza' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '2°' grado, 'B' letra
     UNION ALL SELECT '72000021' dni, 15 dias, '11:45:00' hora, 'Grabó a un compañero en clase sin su permiso.' descripcion, 'Uso indebido del celular' tipo, 'Moderada' gravedad, 'Comunicación al apoderado' accion, 0 siseve, '2°' grado, 'B' letra
     UNION ALL SELECT '72000023' dni, 3 dias, '13:15:00' hora, 'Participó en una pelea a la salida del aula.' descripcion, 'Agresión física' tipo, 'Grave' gravedad, 'Derivación a psicología' accion, 1 siseve, '2°' grado, 'B' letra
     UNION ALL SELECT '72000029' dni, 8 dias, '10:20:00' hora, 'Insultó y amenazó a un compañero frente al grupo.' descripcion, 'Falta de respeto' tipo, 'Grave' gravedad, 'Citación al apoderado' accion, 1 siseve, '3°' grado, 'A' letra
     UNION ALL SELECT '72000032' dni, 22 dias, '09:35:00' hora, 'Llegó tarde a la primera hora sin justificación.' descripcion, 'Tardanza' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '3°' grado, 'A' letra
     UNION ALL SELECT '72000038' dni, 15 dias, '13:15:00' hora, 'Llegó tarde a la primera hora sin justificación.' descripcion, 'Tardanza' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '3°' grado, 'A' letra
     UNION ALL SELECT '72000039' dni, 2 dias, '13:15:00' hora, 'Grabó a un compañero en clase sin su permiso.' descripcion, 'Uso indebido del celular' tipo, 'Moderada' gravedad, 'Comunicación al apoderado' accion, 0 siseve, '3°' grado, 'A' letra
     UNION ALL SELECT '72000045' dni, 2 dias, '12:30:00' hora, 'Llegó tarde a la primera hora sin justificación.' descripcion, 'Tardanza' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '3°' grado, 'B' letra
     UNION ALL SELECT '72000046' dni, 6 dias, '11:45:00' hora, 'Grabó a un compañero en clase sin su permiso.' descripcion, 'Uso indebido del celular' tipo, 'Moderada' gravedad, 'Comunicación al apoderado' accion, 0 siseve, '3°' grado, 'B' letra
     UNION ALL SELECT '72000048' dni, 21 dias, '09:35:00' hora, 'Grabó a un compañero en clase sin su permiso.' descripcion, 'Uso indebido del celular' tipo, 'Moderada' gravedad, 'Comunicación al apoderado' accion, 0 siseve, '3°' grado, 'B' letra
     UNION ALL SELECT '72000050' dni, 18 dias, '10:20:00' hora, 'Salió del aula sin permiso durante la clase.' descripcion, 'Salida sin permiso' tipo, 'Moderada' gravedad, 'Comunicación al apoderado' accion, 0 siseve, '3°' grado, 'B' letra
     UNION ALL SELECT '72000056' dni, 1 dias, '12:30:00' hora, 'Asistió sin la casaca del uniforme.' descripcion, 'Uniforme incompleto' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '4°' grado, 'A' letra
     UNION ALL SELECT '72000058' dni, 5 dias, '10:20:00' hora, 'No presentó el material de trabajo por tercera vez.' descripcion, 'Otra' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '4°' grado, 'A' letra
     UNION ALL SELECT '72000062' dni, 20 dias, '10:20:00' hora, 'Respondió de forma irrespetuosa al docente.' descripcion, 'Falta de respeto' tipo, 'Moderada' gravedad, 'Derivación a tutoría' accion, 0 siseve, '4°' grado, 'A' letra
     UNION ALL SELECT '72000064' dni, 10 dias, '10:20:00' hora, 'No presentó el material de trabajo por tercera vez.' descripcion, 'Otra' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '4°' grado, 'B' letra
     UNION ALL SELECT '72000066' dni, 14 dias, '08:10:00' hora, 'No presentó el material de trabajo por tercera vez.' descripcion, 'Otra' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '4°' grado, 'B' letra
     UNION ALL SELECT '72000072' dni, 8 dias, '12:30:00' hora, 'Salió del aula sin permiso durante la clase.' descripcion, 'Salida sin permiso' tipo, 'Moderada' gravedad, 'Comunicación al apoderado' accion, 0 siseve, '4°' grado, 'B' letra
     UNION ALL SELECT '72000073' dni, 30 dias, '09:35:00' hora, 'Usó el celular durante la clase.' descripcion, 'Uso indebido del celular' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '4°' grado, 'B' letra
     UNION ALL SELECT '72000080' dni, 25 dias, '08:10:00' hora, 'Respondió de forma irrespetuosa al docente.' descripcion, 'Falta de respeto' tipo, 'Moderada' gravedad, 'Derivación a tutoría' accion, 0 siseve, '5°' grado, 'A' letra
     UNION ALL SELECT '72000081' dni, 9 dias, '09:35:00' hora, 'Respondió de forma irrespetuosa al docente.' descripcion, 'Falta de respeto' tipo, 'Moderada' gravedad, 'Derivación a tutoría' accion, 0 siseve, '5°' grado, 'A' letra
     UNION ALL SELECT '72000086' dni, 14 dias, '12:30:00' hora, 'Usó el celular durante la clase.' descripcion, 'Uso indebido del celular' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '5°' grado, 'A' letra
     UNION ALL SELECT '72000094' dni, 8 dias, '12:30:00' hora, 'Usó el celular durante la clase.' descripcion, 'Uso indebido del celular' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '5°' grado, 'B' letra
     UNION ALL SELECT '72000095' dni, 27 dias, '10:20:00' hora, 'Salió del aula sin permiso durante la clase.' descripcion, 'Salida sin permiso' tipo, 'Moderada' gravedad, 'Comunicación al apoderado' accion, 0 siseve, '5°' grado, 'B' letra
     UNION ALL SELECT '72000098' dni, 17 dias, '13:15:00' hora, 'Asistió sin la casaca del uniforme.' descripcion, 'Uniforme incompleto' tipo, 'Leve' gravedad, 'Diálogo con el estudiante' accion, 0 siseve, '5°' grado, 'B' letra
) i
JOIN estudiante e ON e.dni = i.dni
JOIN tipo_incidencia t ON t.nombre = i.tipo
JOIN demo_seccion ds ON ds.grado = i.grado AND ds.letra = i.letra
JOIN docente d ON d.dni = ds.dni_tutor
WHERE DAYOFWEEK(DATE_SUB(CURDATE(), INTERVAL i.dias DAY)) NOT IN (1, 7);

DROP TEMPORARY TABLE IF EXISTS demo_perfil;
DROP TEMPORARY TABLE IF EXISTS demo_asignacion;
DROP TEMPORARY TABLE IF EXISTS demo_seccion;

-- Comprobación
SELECT CONCAT(g.numero_grado, ' "', s.letra, '"') AS seccion,
       CONCAT(d.apellidos, ', ', d.nombres) AS tutor,
       (SELECT COUNT(*) FROM matricula m WHERE m.id_seccion = s.id_seccion AND m.estado = 'Activa') AS estudiantes,
       (SELECT COUNT(*) FROM asignacion_curso ac WHERE ac.id_seccion = s.id_seccion) AS cursos_asignados
FROM seccion s
JOIN grado g ON g.id_grado = s.id_grado
LEFT JOIN docente d ON d.id_docente = s.id_docente_tutor
ORDER BY g.numero_grado, s.letra;
SELECT (SELECT COUNT(*) FROM docente) AS docentes, (SELECT COUNT(*) FROM estudiante) AS estudiantes,
       (SELECT COUNT(*) FROM calificacion) AS calificaciones, (SELECT COUNT(*) FROM asistencia) AS asistencias,
       (SELECT COUNT(*) FROM incidencia) AS incidencias;
