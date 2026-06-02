USE BI_BD;
GO

-- 1. LIMPIEZA DE LA TABLA TIEMPO
DELETE FROM dim_tiempo;
GO

-- 2. ENCENDEMOS PERMISO E INSERTAMOS CON PUROS NÚMEROS (Sin letras para evitar errores)
SET IDENTITY_INSERT dim_tiempo ON;

INSERT INTO dim_tiempo (id_tiempo, fecha, dia, mes, anio, semestre, periodo_academico)
VALUES (
    20260531,          -- id_tiempo (AñoMesDía)
    '2026-05-31',      -- fecha
    31,                -- dia (Número)
    5,                 -- mes (Número cambiado de 'Mayo' a 5 para que no falle)
    2026,              -- anio (Número)
    '1',               -- semestre (Cambiado a texto simple o número)
    '2026'             -- periodo_academico
);

SET IDENTITY_INSERT dim_tiempo OFF;
GO

-- 3. ENLAZAR TABLAS DE HECHOS (¡Ahora sí va a funcionar porque la fecha existe!)
UPDATE fact_bienestar SET id_tiempo = 20260531;
UPDATE fact_rendimiento SET id_tiempo = 20260531;
GO


USE BI_BD;
GO

-- 1. LIMPIAMOS LA TABLA POR SI QUEDÓ ALGÚN RESIDUO ANTERIOR
DELETE FROM dim_salud;
GO

-- 2. ACTIVAMOS EL PERMISO IDENTITY PARA COLOCAR NUESTROS PROPIOS IDs
SET IDENTITY_INSERT dim_salud ON;

-- 3. INSERTAMOS LOS PERFILES EMOCIONALES CON TUS COLUMNAS EXACTAS
INSERT INTO dim_salud (id_salud, estado_emocional, nivel_estres, nivel_ansiedad, nivel_depresion, motivacion)
VALUES 
(1, 'Estable', 'Bajo', 'Bajo', 'Bajo', 'Alta'),
(2, 'Estresado', 'Alto', 'Medio', 'Bajo', 'Media'),
(3, 'Ansioso', 'Medio', 'Alto', 'Bajo', 'Media'),
(4, 'Depresivo', 'Alto', 'Alto', 'Alto', 'Baja'),
(5, 'Agotado', 'Alto', 'Medio', 'Medio', 'Baja');

-- 4. APAGAMOS EL PERMISO DE IDENTIDAD
SET IDENTITY_INSERT dim_salud OFF;
GO

-- 5. AMARRAMOS TU TABLA DE HECHOS (fact_bienestar o la que use salud)
-- Si tu tabla de hechos usa "id_salud", esto le asignará el perfil 1 (Estable) a todos para empezar limpios
UPDATE fact_bienestar SET id_salud = 1;
GO

USE BI_BD;
GO
SELECT * FROM dim_salud;





USE BI_BD;
GO

-- Desactivamos candados relacionales
ALTER TABLE fact_bienestar NOCHECK CONSTRAINT ALL;
ALTER TABLE fact_rendimiento NOCHECK CONSTRAINT ALL;
ALTER TABLE fact_actividad_fisica NOCHECK CONSTRAINT ALL;
GO

-- Vaciamos los datos cruzados
DELETE FROM fact_bienestar;
DELETE FROM fact_rendimiento;
DELETE FROM fact_actividad_fisica;
DELETE FROM dim_estudiante;
GO

-- Reactivamos la seguridad de las llaves foráneas
ALTER TABLE fact_bienestar CHECK CONSTRAINT ALL;
ALTER TABLE fact_rendimiento CHECK CONSTRAINT ALL;
ALTER TABLE fact_actividad_fisica CHECK CONSTRAINT ALL;
GO





USE BI_BD;
GO

-- 1. Apagamos las restricciones un segundo para limpiar sin que SQL proteste
ALTER TABLE fact_bienestar NOCHECK CONSTRAINT ALL;
ALTER TABLE fact_rendimiento NOCHECK CONSTRAINT ALL;
GO

-- 2. Limpiamos las tablas de hechos y la dimensión estudiante
-- (Se limpia hechos primero porque dependen de los estudiantes)
DELETE FROM fact_bienestar;
DELETE FROM fact_rendimiento;
DELETE FROM dim_estudiante;
GO

-- 3. Volvemos a encender el sistema de seguridad relacional
ALTER TABLE fact_bienestar CHECK CONSTRAINT ALL;
ALTER TABLE fact_rendimiento CHECK CONSTRAINT ALL;
GO

-- 4. Comprobación rápida: Debe salir 0 en las tres consultas
SELECT COUNT(*) AS Alumnos_Actuales FROM dim_estudiante;
SELECT COUNT(*) AS Filas_Bienestar FROM fact_bienestar;
SELECT COUNT(*) AS Filas_Rendimiento FROM fact_rendimiento;
