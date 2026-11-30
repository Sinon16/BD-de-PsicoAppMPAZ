-- ==========================================
-- 1. USUARIOS (Clave para ambos: 1234)
-- ==========================================
INSERT INTO usuarios (username, password, nombre_completo, rol, fecha_creacion) VALUES
('psico_maria', '1234', 'Dra. María Paz Fernández', 'PSICOLOGO', CURRENT_TIMESTAMP),
('profe_juan', '1234', 'Prof. Juan Pérez', 'PROFESOR', CURRENT_TIMESTAMP);

-- ==========================================
-- 2. CURSOS (1° Básico A/B hasta 8° Básico A/B)
-- ==========================================
INSERT INTO cursos (nombre) VALUES
('1° Básico A'), -- id 1
('1° Básico B'), -- id 2
('2° Básico A'), -- id 3
('2° Básico B'), -- id 4
('3° Básico A'), -- id 5
('3° Básico B'), -- id 6
('4° Básico A'), -- id 7
('4° Básico B'), -- id 8
('5° Básico A'), -- id 9
('5° Básico B'), -- id 10
('6° Básico A'), -- id 11
('6° Básico B'), -- id 12
('7° Básico A'), -- id 13
('7° Básico B'), -- id 14
('8° Básico A'), -- id 15
('8° Básico B'); -- id 16

-- ==========================================
-- 3. ESTUDIANTES (5 por cada curso = 80)
-- ==========================================
INSERT INTO estudiantes (nombre, curso_id, es_temporal, fecha_creacion) VALUES
-- 1° Básico A (id 1)
('Mateo González', 1, false, CURRENT_TIMESTAMP),
('Sofía Muñoz', 1, false, CURRENT_TIMESTAMP),
('Lucas Rojas', 1, false, CURRENT_TIMESTAMP),
('Emma Díaz', 1, false, CURRENT_TIMESTAMP),
('Benjamín Pérez', 1, false, CURRENT_TIMESTAMP),
-- 1° Básico B (id 2)
('Martina Soto', 2, false, CURRENT_TIMESTAMP),
('Agustín Contreras', 2, false, CURRENT_TIMESTAMP),
('Isabella Silva', 2, false, CURRENT_TIMESTAMP),
('Tomás Martínez', 2, false, CURRENT_TIMESTAMP),
('Emilia Sepúlveda', 2, false, CURRENT_TIMESTAMP),
-- 2° Básico A (id 3)
('Vicente Morales', 3, false, CURRENT_TIMESTAMP),
('Florencia Rodríguez', 3, false, CURRENT_TIMESTAMP),
('Joaquín López', 3, false, CURRENT_TIMESTAMP),
('Maite Fuentes', 3, false, CURRENT_TIMESTAMP),
('Maximiliano Hernández', 3, false, CURRENT_TIMESTAMP),
-- 2° Básico B (id 4)
('Josefa Torres', 4, false, CURRENT_TIMESTAMP),
('Matías Araya', 4, false, CURRENT_TIMESTAMP),
('Amanda Flores', 4, false, CURRENT_TIMESTAMP),
('Gabriel Espinoza', 4, false, CURRENT_TIMESTAMP),
('Antonella Valenzuela', 4, false, CURRENT_TIMESTAMP),
-- 3° Básico A (id 5)
('Alonso Castillo', 5, false, CURRENT_TIMESTAMP),
('Catalina Ramírez', 5, false, CURRENT_TIMESTAMP),
('Gaspar Reyes', 5, false, CURRENT_TIMESTAMP),
('Julieta Gutiérrez', 5, false, CURRENT_TIMESTAMP),
('Diego Castro', 5, false, CURRENT_TIMESTAMP),
-- 3° Básico B (id 6)
('Trinidad Vargas', 6, false, CURRENT_TIMESTAMP),
('Santiago Álvarez', 6, false, CURRENT_TIMESTAMP),
('Valentina Vásquez', 6, false, CURRENT_TIMESTAMP),
('Nicolás Tapia', 6, false, CURRENT_TIMESTAMP),
('Fernanda Fernández', 6, false, CURRENT_TIMESTAMP),
-- 4° Básico A (id 7)
('Lucas Silva', 7, false, CURRENT_TIMESTAMP),
('Sofía Morales', 7, false, CURRENT_TIMESTAMP),
('Cristóbal Sánchez', 7, false, CURRENT_TIMESTAMP),
('Antonia Carrasco', 7, false, CURRENT_TIMESTAMP),
('Ignacio Gómez', 7, false, CURRENT_TIMESTAMP),
-- 4° Básico B (id 8)
('Renata Cortés', 8, false, CURRENT_TIMESTAMP),
('Martín Herrera', 8, false, CURRENT_TIMESTAMP),
('Pascal Núñez', 8, false, CURRENT_TIMESTAMP),
('Bastián Jara', 8, false, CURRENT_TIMESTAMP),
('Isidora Vergara', 8, false, CURRENT_TIMESTAMP),
-- 5° Básico A (id 9)
('Felipe Rivera', 9, false, CURRENT_TIMESTAMP),
('Camila Figueroa', 9, false, CURRENT_TIMESTAMP),
('Sebastián Riquelme', 9, false, CURRENT_TIMESTAMP),
('Constanza García', 9, false, CURRENT_TIMESTAMP),
('Bruno Miranda', 9, false, CURRENT_TIMESTAMP),
-- 5° Básico B (id 10)
('Mateo Gómez', 10, false, CURRENT_TIMESTAMP),
('Javiera Bravo', 10, false, CURRENT_TIMESTAMP),
('Damián Vera', 10, false, CURRENT_TIMESTAMP),
('Elena Molina', 10, false, CURRENT_TIMESTAMP),
('Simón Vega', 10, false, CURRENT_TIMESTAMP),
-- 6° Básico A (id 11)
('Leonardo Campos', 11, false, CURRENT_TIMESTAMP),
('Magdalena Sandoval', 11, false, CURRENT_TIMESTAMP),
('Emilio Zuniga', 11, false, CURRENT_TIMESTAMP),
('Laura Orellana', 11, false, CURRENT_TIMESTAMP),
('Renato Alarcón', 11, false, CURRENT_TIMESTAMP),
-- 6° Básico B (id 12)
('Paz Navarro', 12, false, CURRENT_TIMESTAMP),
('Samuel Paredes', 12, false, CURRENT_TIMESTAMP),
('Belén Salazar', 12, false, CURRENT_TIMESTAMP),
('Franco Garrido', 12, false, CURRENT_TIMESTAMP),
('Victoria Peña', 12, false, CURRENT_TIMESTAMP),
-- 7° Básico A (id 13)
('Daniel Ortiz', 13, false, CURRENT_TIMESTAMP),
('Gabriela Medina', 13, false, CURRENT_TIMESTAMP),
('Andrés Cárdenas', 13, false, CURRENT_TIMESTAMP),
('Lucía Saavedra', 13, false, CURRENT_TIMESTAMP),
('Rafael Lagos', 13, false, CURRENT_TIMESTAMP),
-- 7° Básico B (id 14)
('Clara Bustos', 14, false, CURRENT_TIMESTAMP),
('Esteban Guzmán', 14, false, CURRENT_TIMESTAMP),
('Rocío Herrera', 14, false, CURRENT_TIMESTAMP),
('Pedro Maldonado', 14, false, CURRENT_TIMESTAMP),
('Paloma Palma', 14, false, CURRENT_TIMESTAMP),
-- 8° Básico A (id 15)
('Javier Pino', 15, false, CURRENT_TIMESTAMP),
('Dominga Cáceres', 15, false, CURRENT_TIMESTAMP),
('Rodrigo Leiva', 15, false, CURRENT_TIMESTAMP),
('Colomba Pizarro', 15, false, CURRENT_TIMESTAMP),
('Maximiliano Bravo', 15, false, CURRENT_TIMESTAMP),
-- 8° Básico B (id 16)
('Amparo Godoy', 16, false, CURRENT_TIMESTAMP),
('Elías Cornejo', 16, false, CURRENT_TIMESTAMP),
('Celeste Salinas', 16, false, CURRENT_TIMESTAMP),
('Facundo Carvajal', 16, false, CURRENT_TIMESTAMP),
('Mía Yáñez', 16, false, CURRENT_TIMESTAMP);

-- ==========================================
-- 4. CUESTIONARIOS (3 cuestionarios de psicología escolar)
-- ==========================================
INSERT INTO cuestionarios (titulo, descripcion, instrucciones_profesor, especificaciones_tecnicas_psicologo, rango_edad, tiempo_estimado_minutos) VALUES
(
  'Cuestionario de Habilidades Socioemocionales',
  'Evalúa la empatía, el manejo de emociones y la relación con pares y docentes en el entorno escolar.',
  'Lea las instrucciones en voz alta y asegúrese de que el estudiante responda con calma y sin distracciones.',
  'Escala Likert de 5 puntos (1: Nunca a 5: Siempre). Puntaje máximo: 50 puntos.',
  '6-14 años',
  15
),
(
  'Escala de Autoestima y Confianza Escolar',
  'Mide la percepción que tiene el estudiante sobre sus propias capacidades académicas y valor personal.',
  'Indique al estudiante que no existen respuestas correctas o incorrectas, solo su opinión personal.',
  'Escala Likert de 5 puntos (1: Totalmente en desacuerdo a 5: Totalmente de acuerdo). Puntaje máximo: 50 puntos.',
  '8-14 años',
  15
),
(
  'Inventario de Ansiedad Escolar y Manejo del Estrés',
  'Identifica niveles de preocupación frente a pruebas, exposiciones y convivencia diaria en el colegio.',
  'Aplicar en un espacio privado o silencioso. Observar signos de nerviosismo durante la aplicación.',
  'Escala de frecuencia de 5 puntos (1: Nunca a 5: Siempre). A mayor puntaje, mayor nivel de estrés percibido.',
  '8-14 años',
  20
);

-- ==========================================
-- 5. PREGUNTAS (10 por cada cuestionario = 30)
-- ==========================================
-- Cuestionario 1: Habilidades Socioemocionales (IDs 1 al 10)
INSERT INTO preguntas (enunciado, orden, cuestionario_id) VALUES
('¿Cómo te sientes al trabajar en equipo con tus compañeros?', 1, 1),
('¿Qué tan fácil te resulta expresar lo que sientes cuando te molestas?', 2, 1),
('¿Sientes que tus profesores escuchan tus dudas durante las clases?', 3, 1),
('¿Logras calmarte con facilidad después de una discusión con un amigo?', 4, 1),
('¿Te resulta sencillo pedir ayuda a un adulto cuando tienes un problema?', 5, 1),
('¿Te preocupas cuando ves que un compañero está triste o solo?', 6, 1),
('¿Respetas el turno de los demás cuando están hablando en clase?', 7, 1),
('¿Te sientes aceptado y valorado por tu grupo de amigos en el colegio?', 8, 1),
('¿Eres capaz de reconocer cuando te has equivocado y pedir disculpas?', 9, 1),
('¿Disfrutas participar en actividades grupales o recreos con tu curso?', 10, 1);

-- Cuestionario 2: Autoestima y Confianza Escolar (IDs 11 al 20)
INSERT INTO preguntas (enunciado, orden, cuestionario_id) VALUES
('¿Sientes que eres capaz de aprender cosas nuevas si te esfuerzas?', 1, 2),
('¿Te sientes orgulloso de los trabajos y tareas que realizas?', 2, 2),
('¿Crees que tienes cualidades positivas que los demás valoran?', 3, 2),
('Cuando te equivocas en una tarea, ¿intentas volver a hacerlo sin rendirte?', 4, 2),
('¿Te sientes seguro al dar tu opinión frente al resto del curso?', 5, 2),
('¿Consideras que eres igual de valioso que tus demás compañeros?', 6, 2),
('¿Te sientes conforme contigo mismo la mayor parte del tiempo?', 7, 2),
('¿Confías en tus capacidades antes de rendir una evaluación?', 8, 2),
('¿Aceptas los comentarios o correcciones de tus profesores sin desanimarte?', 9, 2),
('¿Sientes que puedes lograr las metas que te propones este año escolar?', 10, 2);

-- Cuestionario 3: Ansiedad Escolar y Manejo del Estrés (IDs 21 al 30)
INSERT INTO preguntas (enunciado, orden, cuestionario_id) VALUES
('¿Sientes nervios o dolor de estómago antes de entrar a una prueba?', 1, 3),
('¿Te cuesta concentrarte en clases porque piensas en muchas cosas a la vez?', 2, 3),
('¿Te preocupa demasiado cometer errores frente a tus compañeros?', 3, 3),
('¿Sientes que te cuesta dormir la noche anterior a una presentación oral?', 4, 3),
('¿Te sientes abrumado cuando tienes varias tareas para la misma semana?', 5, 3),
('¿Evitas levantar la mano en clase por miedo a equivocarte?', 6, 3),
('¿Sientes tensión en el cuerpo o cansancio extremo al terminar la jornada escolar?', 7, 3),
('¿Te cuesta relajarte durante los recreos pensando en las clases siguientes?', 8, 3),
('¿Sientes miedo de no cumplir con las expectativas de tus padres o profesores?', 9, 3),
('¿Necesitas salir de la sala o tomar un respiro cuando hay mucho ruido en el curso?', 10, 3);

-- ==========================================
-- 6. APLICACIONES DE EVALUACIÓN (5 aplicaciones evaluadas)
-- ==========================================
INSERT INTO aplicaciones_evaluacion (
  codigo_temporal, estado, fecha_inicio, fecha_finalizacion, fecha_revision,
  puntaje_total, interpretacion_puntaje, observaciones_psicologo, indicaciones_para_profesor,
  estudiante_id, cuestionario_id, evaluador_id
) VALUES
(
  'EST-101', 'REVISADA',
  PARSEDATETIME('2026-11-10 09:00:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-10 09:14:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-10 11:30:00', 'yyyy-MM-dd HH:mm:ss'),
  42, 'Desarrollo Socioemocional Alto',
  'El estudiante demuestra excelente empatía y comunicación con sus pares.',
  'Mantener su rol participativo en actividades grupales.',
  31, 1, 1
),
(
  'EST-102', 'REVISADA',
  PARSEDATETIME('2026-11-12 10:15:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-12 10:28:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-12 14:00:00', 'yyyy-MM-dd HH:mm:ss'),
  28, 'Autoestima Escolar Moderada-Baja',
  'Se observa inseguridad frente a evaluaciones y miedo al error.',
  'Reforzar positivamente sus avances diarios y evitar correcciones públicas.',
  32, 2, 1
),
(
  'EST-103', 'COMPLETADA',
  PARSEDATETIME('2026-11-15 11:00:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-15 11:18:00', 'yyyy-MM-dd HH:mm:ss'),
  NULL,
  36, 'Nivel de Ansiedad Escolar Moderado',
  NULL,
  NULL,
  46, 3, 2
),
(
  'EST-104', 'REVISADA',
  PARSEDATETIME('2026-11-18 08:45:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-18 08:59:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-18 12:10:00', 'yyyy-MM-dd HH:mm:ss'),
  45, 'Autoestima y Confianza Alta',
  'Estudiante con sólida percepción de autoeficacia y resiliencia ante el error.',
  'Ofrecer desafíos académicos adicionales para mantener su motivación.',
  61, 2, 1
),
(
  'EST-105', 'COMPLETADA',
  PARSEDATETIME('2026-11-20 14:30:00', 'yyyy-MM-dd HH:mm:ss'),
  PARSEDATETIME('2026-11-20 14:44:00', 'yyyy-MM-dd HH:mm:ss'),
  NULL,
  34, 'Desarrollo Socioemocional Promedio',
  NULL,
  NULL,
  71, 1, 2
);

-- ==========================================
-- 7. RESPUESTAS DETALLE (Para las 5 aplicaciones)
-- ==========================================
INSERT INTO respuestas_detalle (opcion_seleccionada, valor_puntaje, fecha_respuesta, pregunta_id, aplicacion_id) VALUES
-- Aplicación 1 (Cuestionario 1)
('Siempre', 5, PARSEDATETIME('2026-11-10 09:02:00', 'yyyy-MM-dd HH:mm:ss'), 1, 1),
('Casi siempre', 4, PARSEDATETIME('2026-11-10 09:04:00', 'yyyy-MM-dd HH:mm:ss'), 2, 1),
('Siempre', 5, PARSEDATETIME('2026-11-10 09:06:00', 'yyyy-MM-dd HH:mm:ss'), 3, 1),
('Casi siempre', 4, PARSEDATETIME('2026-11-10 09:09:00', 'yyyy-MM-dd HH:mm:ss'), 4, 1),
('Siempre', 5, PARSEDATETIME('2026-11-10 09:12:00', 'yyyy-MM-dd HH:mm:ss'), 6, 1),

-- Aplicación 2 (Cuestionario 2)
('A veces', 3, PARSEDATETIME('2026-11-12 10:17:00', 'yyyy-MM-dd HH:mm:ss'), 11, 2),
('Casi nunca', 2, PARSEDATETIME('2026-11-12 10:19:00', 'yyyy-MM-dd HH:mm:ss'), 12, 2),
('A veces', 3, PARSEDATETIME('2026-11-12 10:22:00', 'yyyy-MM-dd HH:mm:ss'), 15, 2),
('Casi nunca', 2, PARSEDATETIME('2026-11-12 10:25:00', 'yyyy-MM-dd HH:mm:ss'), 18, 2),
('A veces', 3, PARSEDATETIME('2026-11-12 10:27:00', 'yyyy-MM-dd HH:mm:ss'), 20, 2),

-- Aplicación 3 (Cuestionario 3)
('Casi siempre', 4, PARSEDATETIME('2026-11-15 11:03:00', 'yyyy-MM-dd HH:mm:ss'), 21, 3),
('A veces', 3, PARSEDATETIME('2026-11-15 11:06:00', 'yyyy-MM-dd HH:mm:ss'), 22, 3),
('Casi siempre', 4, PARSEDATETIME('2026-11-15 11:10:00', 'yyyy-MM-dd HH:mm:ss'), 24, 3),
('Siempre', 5, PARSEDATETIME('2026-11-15 11:14:00', 'yyyy-MM-dd HH:mm:ss'), 25, 3),
('A veces', 3, PARSEDATETIME('2026-11-15 11:17:00', 'yyyy-MM-dd HH:mm:ss'), 29, 3),

-- Aplicación 4 (Cuestionario 2)
('Siempre', 5, PARSEDATETIME('2026-11-18 08:47:00', 'yyyy-MM-dd HH:mm:ss'), 11, 4),
('Casi siempre', 4, PARSEDATETIME('2026-11-18 08:50:00', 'yyyy-MM-dd HH:mm:ss'), 13, 4),
('Siempre', 5, PARSEDATETIME('2026-11-18 08:53:00', 'yyyy-MM-dd HH:mm:ss'), 14, 4),
('Siempre', 5, PARSEDATETIME('2026-11-18 08:56:00', 'yyyy-MM-dd HH:mm:ss'), 17, 4),
('Casi siempre', 4, PARSEDATETIME('2026-11-18 08:58:00', 'yyyy-MM-dd HH:mm:ss'), 20, 4),

-- Aplicación 5 (Cuestionario 1)
('Casi siempre', 4, PARSEDATETIME('2026-11-20 14:32:00', 'yyyy-MM-dd HH:mm:ss'), 1, 5),
('A veces', 3, PARSEDATETIME('2026-11-20 14:35:00', 'yyyy-MM-dd HH:mm:ss'), 2, 5),
('Casi siempre', 4, PARSEDATETIME('2026-11-20 14:38:00', 'yyyy-MM-dd HH:mm:ss'), 5, 5),
('A veces', 3, PARSEDATETIME('2026-11-20 14:41:00', 'yyyy-MM-dd HH:mm:ss'), 8, 5),
('Casi siempre', 4, PARSEDATETIME('2026-11-20 14:43:00', 'yyyy-MM-dd HH:mm:ss'), 10, 5);

-- ==========================================
-- 8. ASISTENCIAS DE EJEMPLO
-- ==========================================
INSERT INTO asistencias (fecha, presente, estado, fecha_inicio, fecha_termino, estudiante_id, registrado_por_id) VALUES
(CURRENT_DATE(), true, 'ASISTIDO', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 31, 2),
(CURRENT_DATE(), false, 'PENDIENTE', CURRENT_TIMESTAMP, NULL, 32, 2);