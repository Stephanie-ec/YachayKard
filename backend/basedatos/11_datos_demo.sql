-- YachayKard - Datos de demostración (todos ficticios)
-- Ejecutar después de los scripts 01 a 10. Se ejecuta una sola vez.
--
-- Agrega 18 estudiantes (1° A queda con 14 y 1° B con 10) con tres perfiles:
--   bueno   : asiste siempre y obtiene A o AD
--   regular : alguna falta (una justificada) y notas B o A
--   riesgo  : varias faltas recientes, nivel C en Matemática; uno con incidencia grave
-- Las fechas de asistencia e incidencias se calculan desde el día en que se ejecuta el script
-- (últimos 35 días, solo de lunes a viernes, sin incluir hoy), para que el cálculo de riesgo
-- y las alertas del tutor siempre tengan datos recientes.
-- Las predicciones y las alertas no se insertan: se generan desde la aplicación
-- (Panel → Calcular riesgo; luego la Bandeja del tutor).

USE yachaykard_db;
SET SQL_SAFE_UPDATES = 0;

SET @u_doc = (SELECT id_usuario FROM usuario WHERE username = 'docente');
SET @u_aux = (SELECT id_usuario FROM usuario WHERE username = 'auxiliar');
SET @aux   = (SELECT id_auxiliar FROM auxiliar WHERE id_usuario = @u_aux);
SET @grado1 = (SELECT id_grado FROM grado WHERE numero_grado = '1°' AND nivel = 'Secundaria');
SET @secA  = (SELECT id_seccion FROM seccion WHERE id_grado = @grado1 AND letra = 'A');
SET @secB  = (SELECT id_seccion FROM seccion WHERE id_grado = @grado1 AND letra = 'B');
SET @mat   = (SELECT id_curso FROM curso WHERE nombre_curso = 'Matemática');
SET @com   = (SELECT id_curso FROM curso WHERE nombre_curso = 'Comunicación');
SET @p1 = (SELECT id_periodo FROM periodo WHERE nombre_periodo = 'I Trimestre');
SET @p2 = (SELECT id_periodo FROM periodo WHERE nombre_periodo = 'II Trimestre');
SET @p3 = (SELECT id_periodo FROM periodo WHERE nombre_periodo = 'III Trimestre');

-- 1. Apoderados (dos sin celular, para ver el aviso "Apoderado sin celular")
INSERT INTO apoderado (dni, nombres, telefono) VALUES
     ('42000007', 'Rosa Quispe Mamani',     '981000007'),
     ('42000008', 'Juan Vargas Soto',       '981000008'),
     ('42000009', 'Elena Chávez Ruiz',      '981000009'),
     ('42000010', 'Miguel Ortiz Lazo',      NULL),
     ('42000011', 'Carmen Silva Pinto',     '981000011'),
     ('42000012', 'Raúl Medina Paz',        '981000012'),
     ('42000013', 'Gloria Rojas Inga',      '981000013'),
     ('42000014', 'Víctor Cáceres Luna',    '981000014'),
     ('42000015', 'Patricia León Arce',     '981000015'),
     ('42000016', 'Hugo Salazar Vera',      '981000016'),
     ('42000017', 'Teresa Gómez Cano',      '981000017'),
     ('42000018', 'Óscar Herrera Ríos',     NULL),
     ('42000019', 'Silvia Navarro Polo',    '981000019'),
     ('42000020', 'Alberto Campos Ríos',    '981000020'),
     ('42000021', 'Mónica Reyes Tello',     '981000021'),
     ('42000022', 'Fernando Ayala Cruz',    '981000022'),
     ('42000023', 'Diana Paredes Sosa',     '981000023'),
     ('42000024', 'Enrique Vega Lima',      '981000024');

-- 2. Estudiantes
INSERT INTO estudiante (dni, nombres, apellidos, fecha_nacimiento, id_apoderado, id_siagie, codigo_estudiante)
SELECT e.dni, e.nombres, e.apellidos, e.nacimiento, a.id_apoderado, e.siagie, e.codigo
FROM (
     SELECT '71234507' dni, 'Lucas' nombres, 'Quispe Mamani' apellidos, '2013-02-11' nacimiento, '42000007' dni_apo, 'S0007' siagie, '00000000000007' codigo
     UNION ALL SELECT '71234508', 'Isabella',  'Vargas Soto',     '2013-05-03', '42000008', 'S0008', '00000000000008'
     UNION ALL SELECT '71234509', 'Thiago',    'Chávez Ruiz',     '2013-08-27', '42000009', 'S0009', '00000000000009'
     UNION ALL SELECT '71234510', 'Valentina', 'Ortiz Lazo',      '2013-11-14', '42000010', 'S0010', '00000000000010'
     UNION ALL SELECT '71234511', 'Gabriel',   'Silva Pinto',     '2013-06-20', '42000011', 'S0011', '00000000000011'
     UNION ALL SELECT '71234512', 'Mariana',   'Medina Paz',      '2013-01-09', '42000012', 'S0012', '00000000000012'
     UNION ALL SELECT '71234513', 'Adrián',    'Rojas Inga',      '2013-04-25', '42000013', 'S0013', '00000000000013'
     UNION ALL SELECT '71234514', 'Luciana',   'Cáceres Luna',    '2013-09-02', '42000014', 'S0014', '00000000000014'
     UNION ALL SELECT '71234515', 'Joaquín',   'León Arce',       '2013-12-07', '42000015', 'S0015', '00000000000015'
     UNION ALL SELECT '71234516', 'Antonella', 'Salazar Vera',    '2013-03-30', '42000016', 'S0016', '00000000000016'
     UNION ALL SELECT '71234517', 'Daniel',    'Gómez Cano',      '2013-07-16', '42000017', 'S0017', '00000000000017'
     UNION ALL SELECT '71234518', 'Ximena',    'Herrera Ríos',    '2013-10-21', '42000018', 'S0018', '00000000000018'
     UNION ALL SELECT '71234519', 'Benjamín',  'Navarro Polo',    '2013-02-28', '42000019', 'S0019', '00000000000019'
     UNION ALL SELECT '71234520', 'Renata',    'Campos Ríos',     '2013-05-19', '42000020', 'S0020', '00000000000020'
     UNION ALL SELECT '71234521', 'Santiago',  'Reyes Tello',     '2013-08-08', '42000021', 'S0021', '00000000000021'
     UNION ALL SELECT '71234522', 'Fernanda',  'Ayala Cruz',      '2013-11-30', '42000022', 'S0022', '00000000000022'
     UNION ALL SELECT '71234523', 'Emilio',    'Paredes Sosa',    '2013-06-04', '42000023', 'S0023', '00000000000023'
     UNION ALL SELECT '71234524', 'Catalina',  'Vega Lima',       '2013-01-26', '42000024', 'S0024', '00000000000024'
) e
JOIN apoderado a ON a.dni = e.dni_apo;

-- 3. Matrículas 2026: 71234507 a 71234516 en 1° A; 71234517 a 71234524 en 1° B.
--    71234524 se trasladó a otro colegio (sirve para ver el estado "Trasladado").
INSERT INTO matricula (fecha_matricula, anio_lectivo, estado, id_estudiante, id_seccion)
SELECT '2026-03-02', '2026',
       CASE WHEN dni = '71234524' THEN 'Trasladado' ELSE 'Activa' END,
       id_estudiante,
       CASE WHEN dni <= '71234516' THEN @secA ELSE @secB END
FROM estudiante
WHERE dni BETWEEN '71234507' AND '71234524';

-- 4. Perfil de cada estudiante activo (tabla temporal, solo para este script)
DROP TEMPORARY TABLE IF EXISTS demo_perfil;
CREATE TEMPORARY TABLE demo_perfil (
    id_estudiante INT PRIMARY KEY,
    id_seccion    INT NOT NULL,
    perfil        VARCHAR(10) NOT NULL
);
INSERT INTO demo_perfil (id_estudiante, id_seccion, perfil)
SELECT e.id_estudiante, m.id_seccion,
       CASE
           WHEN e.dni IN ('71234504', '71234509', '71234513', '71234520') THEN 'riesgo'
           WHEN e.dni IN ('71234502', '71234506', '71234508', '71234511', '71234515', '71234518', '71234522') THEN 'regular'
           ELSE 'bueno'
       END
FROM estudiante e
JOIN matricula m ON m.id_estudiante = e.id_estudiante AND m.anio_lectivo = '2026' AND m.estado = 'Activa';

-- 5. Calificaciones de 1° A en Matemática y Comunicación (todas sus competencias):
--    mayo (I Trimestre), agosto (II Trimestre), octubre y noviembre (III Trimestre).
--    INSERT IGNORE conserva las calificaciones que ya cargó el script 07.
INSERT IGNORE INTO calificacion (id_estudiante, id_competencia, id_periodo, mes, nivel_mensual,
                                 fortaleza, debilidad, conclusion_descriptiva)
SELECT n.id_estudiante, n.id_competencia, n.id_periodo, n.mes, n.nivel,
       CASE WHEN n.nivel IN ('AD', 'A') THEN 'Resuelve las actividades con autonomía' END,
       CASE WHEN n.nivel IN ('B', 'C') THEN 'Requiere acompañamiento para completar las actividades' END,
       CONCAT('El estudiante alcanzó el nivel ', n.nivel, ' en ', n.descripcion,
              CASE WHEN n.nivel IN ('AD', 'A') THEN '. Resuelve las actividades con autonomía.'
                   ELSE '. Requiere acompañamiento para completar las actividades.' END)
FROM (
    SELECT p.id_estudiante, c.id_competencia, c.descripcion, t.id_periodo, t.mes,
           CASE p.perfil
               WHEN 'bueno'   THEN IF(MOD(p.id_estudiante + c.id_competencia + t.mes, 3) = 0, 'AD', 'A')
               WHEN 'regular' THEN IF(MOD(p.id_estudiante + c.id_competencia + t.mes, 3) = 0, 'A', 'B')
               ELSE IF(c.id_curso = @mat AND t.id_periodo = @p3, 'C',
                       IF(MOD(p.id_estudiante + c.id_competencia + t.mes, 2) = 0, 'C', 'B'))
           END AS nivel
    FROM demo_perfil p
    JOIN competencia c ON c.id_curso IN (@mat, @com)
    JOIN (SELECT @p1 AS id_periodo, 5 AS mes
          UNION ALL SELECT @p2, 8
          UNION ALL SELECT @p3, 10
          UNION ALL SELECT @p3, 11) t
    WHERE p.id_seccion = @secA
) n;

-- 6. Cierre de los trimestres I y II (permite exportar esos periodos a RegNotas)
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

-- 7. Asistencia de los últimos 35 días (lunes a viernes, sin hoy) para 1° A y 1° B
INSERT IGNORE INTO asistencia (fecha, estado, id_estudiante, id_auxiliar, id_justificacion)
WITH RECURSIVE dias (n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM dias WHERE n < 35
)
SELECT DATE_SUB(CURDATE(), INTERVAL d.n DAY),
       CASE p.perfil
           WHEN 'bueno'   THEN IF(MOD(p.id_estudiante * 3 + d.n, 17) = 0, 'Tardanza', 'Presente')
           WHEN 'regular' THEN CASE WHEN MOD(p.id_estudiante + d.n, 11) = 0 THEN 'Falta'
                                    WHEN MOD(p.id_estudiante + d.n, 7) = 0 THEN 'Tardanza'
                                    ELSE 'Presente' END
           ELSE CASE WHEN d.n <= 10 THEN IF(MOD(p.id_estudiante + d.n, 4) = 0, 'Tardanza', 'Falta')
                     WHEN MOD(p.id_estudiante + d.n, 3) = 0 THEN 'Falta'
                     ELSE 'Presente' END
       END,
       p.id_estudiante, @aux, NULL
FROM demo_perfil p
CROSS JOIN dias d
WHERE DAYOFWEEK(DATE_SUB(CURDATE(), INTERVAL d.n DAY)) NOT IN (1, 7);

-- 8. Justificaciones: la falta más reciente de cada estudiante con perfil regular
INSERT INTO justificacion (fecha_inicio, fecha_fin, motivo, evidencia, id_estudiante, id_usuario)
SELECT MAX(a.fecha), MAX(a.fecha),
       IF(MOD(a.id_estudiante, 2) = 0, 'Cita médica', 'Trámite familiar'), NULL,
       a.id_estudiante, @u_aux
FROM asistencia a
JOIN demo_perfil p ON p.id_estudiante = a.id_estudiante AND p.perfil = 'regular'
WHERE a.estado = 'Falta'
  AND a.id_justificacion IS NULL
  AND a.fecha >= DATE_SUB(CURDATE(), INTERVAL 35 DAY)
GROUP BY a.id_estudiante;

UPDATE asistencia a
JOIN justificacion j ON j.id_estudiante = a.id_estudiante
                    AND a.fecha BETWEEN j.fecha_inicio AND j.fecha_fin
SET a.id_justificacion = j.id_justificacion
WHERE a.estado = 'Falta'
  AND a.id_justificacion IS NULL;

-- 9. Incidencias recientes (una grave con registro en SíseVe)
INSERT INTO incidencia (fecha_hora, descripcion, id_estudiante, id_tipo_incidencia, gravedad,
                        accion_tomada, id_usuario, id_curso, requiere_siseve)
SELECT TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL i.dias DAY), i.hora), i.descripcion, e.id_estudiante,
       t.id_tipo_incidencia, i.gravedad, i.accion, @u_doc, i.curso, i.siseve
FROM (
     SELECT '71234509' dni, 3 dias, '10:15:00' hora, 'Empujó a un compañero durante el recreo y le causó un golpe en el brazo.' descripcion,
            'Agresión física' tipo, 'Grave' gravedad, 'Citación al apoderado' accion, NULL curso, 1 siseve
     UNION ALL SELECT '71234513', 5, '09:40:00', 'Salió del aula sin permiso durante la clase de Matemática.',
            'Salida sin permiso', 'Moderada', 'Comunicación al apoderado', @mat, 0
     UNION ALL SELECT '71234508', 8, '11:20:00', 'Usó el celular durante la lectura en clase.',
            'Uso indebido del celular', 'Leve', 'Diálogo con el estudiante', @com, 0
     UNION ALL SELECT '71234511', 12, '08:05:00', 'Llegó 20 minutos tarde a la primera hora.',
            'Tardanza', 'Leve', 'Diálogo con el estudiante', @mat, 0
     UNION ALL SELECT '71234504', 15, '12:30:00', 'Respondió de forma irrespetuosa al docente.',
            'Falta de respeto', 'Moderada', 'Derivación a tutoría', @com, 0
     UNION ALL SELECT '71234515', 20, '10:50:00', 'Asistió sin la casaca del uniforme.',
            'Uniforme incompleto', 'Leve', 'Diálogo con el estudiante', NULL, 0
     UNION ALL SELECT '71234520', 6, '09:00:00', 'Discutió con un compañero y se negó a trabajar en grupo.',
            'Falta de respeto', 'Moderada', 'Derivación a psicología', NULL, 0
) i
JOIN estudiante e ON e.dni = i.dni
JOIN tipo_incidencia t ON t.nombre = i.tipo;

DROP TEMPORARY TABLE IF EXISTS demo_perfil;

-- Comprobación
SELECT s.letra AS seccion, COUNT(*) AS estudiantes_activos
FROM matricula m JOIN seccion s ON s.id_seccion = m.id_seccion
WHERE m.anio_lectivo = '2026' AND m.estado = 'Activa'
GROUP BY s.letra;
SELECT (SELECT COUNT(*) FROM calificacion)   AS calificaciones,
       (SELECT COUNT(*) FROM reporte_cierre) AS cierres,
       (SELECT COUNT(*) FROM asistencia)     AS asistencias,
       (SELECT COUNT(*) FROM justificacion)  AS justificaciones,
       (SELECT COUNT(*) FROM incidencia)     AS incidencias;
