USE BI_BD;
GO

-- =========================================
-- 🏛️ CREACIÓN DE DIMENSIONES (Frontend & Filtros BI)
-- =========================================

CREATE TABLE dim_estudiante (
    id_estudiante VARCHAR(50) PRIMARY KEY,
    codigo_universitario VARCHAR(50),
    nombres VARCHAR(100),
    apellidos VARCHAR(100),
    edad INT,
    sexo VARCHAR(20),                      
    carrera VARCHAR(100),
    facultad VARCHAR(100),
    ciclo INT,
    fecha_nacimiento DATE,
    estado_matricula VARCHAR(50)
);

CREATE TABLE dim_tiempo (
    id_tiempo INT PRIMARY KEY IDENTITY(1,1),
    fecha DATE,
    anio INT,
    mes INT,
    dia INT,
    semestre VARCHAR(20),                  
    periodo_academico VARCHAR(20)
);

CREATE TABLE dim_salud (
    id_salud INT PRIMARY KEY IDENTITY(1,1),
    estado_emocional VARCHAR(100),
    nivel_estres VARCHAR(50),
    nivel_ansiedad VARCHAR(50),
    nivel_depresion VARCHAR(50),           
    motivacion VARCHAR(50)
);
GO

-- =========================================
-- 📊 CREACIÓN DE TABLAS DE HECHOS (Métricas del Dashboard)
-- =========================================

CREATE TABLE fact_bienestar (
    id_bienestar INT PRIMARY KEY IDENTITY(1,1),
    id_estudiante VARCHAR(50) FOREIGN KEY REFERENCES dim_estudiante(id_estudiante),
    id_tiempo INT FOREIGN KEY REFERENCES dim_tiempo(id_tiempo), 
    id_salud INT FOREIGN KEY REFERENCES dim_salud(id_salud),   
    nivel_estres_num FLOAT,                                    
    nivel_ansiedad_num FLOAT,
    bienestar_general FLOAT,
    horas_sueno FLOAT,
    actividad_fisica VARCHAR(50),                              
    estado_emocional VARCHAR(100)
);

CREATE TABLE fact_rendimiento (
    id_rendimiento INT PRIMARY KEY IDENTITY(1,1),
    id_estudiante VARCHAR(50) FOREIGN KEY REFERENCES dim_estudiante(id_estudiante),
    id_tiempo INT FOREIGN KEY REFERENCES dim_tiempo(id_tiempo),
    promedio_general FLOAT,
    asistencia FLOAT,
    cursos_aprobados INT,
    cursos_desaprobados INT,
    creditos_aprobados INT,
    ciclo_academico VARCHAR(50),
    riesgo_academico VARCHAR(50)
);

CREATE TABLE fact_actividad_fisica (
    id_actividad INT PRIMARY KEY IDENTITY(1,1),
    id_estudiante VARCHAR(50) FOREIGN KEY REFERENCES dim_estudiante(id_estudiante),
    id_tiempo INT FOREIGN KEY REFERENCES dim_tiempo(id_tiempo), 
    horas_ejercicio FLOAT,
    tipo_actividad VARCHAR(100),
    frecuencia_semanal FLOAT
);

-- =========================================
-- 🧠 TABLA DE RESULTADOS DE IA (Destino final de Google Colab)
-- =========================================

CREATE TABLE fact_predicciones (
    id_prediccion INT PRIMARY KEY IDENTITY(1,1),
    id_estudiante VARCHAR(50) FOREIGN KEY REFERENCES dim_estudiante(id_estudiante),
    id_tiempo INT FOREIGN KEY REFERENCES dim_tiempo(id_tiempo), 
    prediccion_bienestar FLOAT,
    nivel_riesgo INT,                  
    probabilidad_alerta FLOAT,          
    prediccion_nota_futura FLOAT,      
    perfil_cluster INT,                
    precision_modelo FLOAT,
    fecha_prediccion DATE,
    riesgo_emocional FLOAT,
    probabilidad_abandono FLOAT,
    alerta_temprana VARCHAR(50),
    prediccion_ia VARCHAR(100)          
);
GO

--experimentar
USE BI_BD;
GO

-- 1. Forzamos la inserción del ID 1 en dim_tiempo usando solo la llave
SET IDENTITY_INSERT dim_tiempo ON;
INSERT INTO dim_tiempo (id_tiempo) VALUES (1);
SET IDENTITY_INSERT dim_tiempo OFF;

-- 2. Forzamos la inserción del ID 1 en dim_salud usando solo la llave
SET IDENTITY_INSERT dim_salud ON;
INSERT INTO dim_salud (id_salud) VALUES (1);
SET IDENTITY_INSERT dim_salud OFF;
GO

--EXTRACCION DE DATOS PARA A CSV--
USE BI_BD;
GO

SELECT 
    b.id_estudiante,
    b.nivel_estres_num,
    b.nivel_ansiedad_num,
    b.horas_sueno,
    r.promedio_general,
    r.asistencia
FROM fact_bienestar b
JOIN fact_rendimiento r 
    ON b.id_estudiante = r.id_estudiante;
GO

SELECT * FROM fact_actividad_fisica;