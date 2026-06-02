import pandas as pd
import pyodbc
import os

def generar_respaldo_total_bd():
    print("⏳ Iniciando la extracción de datos desde SQL Server (BI_BD)...")
    
    # 1. Configurar la conexión a tu SQL Server local
    # Recuerda cambiar 'LAPTOP-CESAR\\SQLEXPRESS' por el nombre real de tu servidor
    conn_str = 'DRIVER={SQL Server};SERVER=LAPTOP-CESAR\\SQLEXPRESS;DATABASE=BI_BD;Trusted_Connection=yes;'
    
    try:
        conn = pyodbc.connect(conn_str)
        print("⚡ ¡Conexión exitosa a la base de datos BI_BD!")
        
        # ------------------------------------------------======================
        # RESPALDO 1: El archivo principal que procesas en Google Colab
        # (Une fact_bienestar con fact_rendimiento para tus 6 columnas clave)
        # ----------------------------------------------------------------======
        query_colab = """
        SELECT 
            b.id_estudiante,
            b.nivel_estres_num,
            b.nivel_ansiedad_num,
            b.horas_sueno,
            r.promedio_general,
            r.asistencia
        FROM fact_bienestar b
        JOIN fact_rendimiento r ON b.id_estudiante = r.id_estudiante;
        """
        print(" -> Extrayendo datos cruzados para Google Colab...")
        df_colab = pd.read_sql(query_colab, conn)
        
        # Asegurar que exista la carpeta 'BD' en tu proyecto de Visual Studio
        if not os.path.exists("BD"):
            os.makedirs("BD")
            
        # Guardamos sin cabeceras (header=False) y separado por punto y coma para Colab
        ruta_colab = os.path.join("BD", "datos_estudiante.csv")
        df_colab.to_csv(ruta_colab, sep=';', index=False, header=False, encoding='utf-8')
        print(f"✅ Archivo guardado con éxito para Colab en: {ruta_colab}")
        
        # ------------------------------------------------======================
        # RESPALDO 2: Tabla de Actividad Física (La que agregaste al final)
        # ----------------------------------------------------------------======
        query_actividad = "SELECT * FROM fact_actividad_fisica;"
        print(" -> Extrayendo tabla fact_actividad_fisica...")
        df_actividad = pd.read_sql(query_actividad, conn)
        
        ruta_actividad = os.path.join("BD", "fact_actividad_fisica.csv")
        df_actividad.to_csv(ruta_actividad, sep=';', index=False, encoding='utf-8')
        print(f"✅ Archivo de actividad física guardado en: {ruta_actividad}")
        
        # ------------------------------------------------======================
        # RESPALDO 3: Estudiantes, Tiempo y Salud (Para filtros de Power BI / Streamlit)
        # ----------------------------------------------------------------======
        print(" -> Extrayendo dimensiones de control...")
        pd.read_sql("SELECT * FROM dim_estudiante;", conn).to_csv(os.path.join("BD", "dim_estudiante.csv"), sep=';', index=False, encoding='utf-8')
        pd.read_sql("SELECT * FROM dim_tiempo;", conn).to_csv(os.path.join("BD", "dim_tiempo.csv"), sep=';', index=False, encoding='utf-8')
        pd.read_sql("SELECT * FROM dim_salud;", conn).to_csv(os.path.join("BD", "dim_salud.csv"), sep=';', index=False, encoding='utf-8')
        
        print("\n🎉 ¡PROCESO TERMINADO! Todas las tablas creadas están respaldadas en la carpeta 'BD'.")
        conn.close()

    except Exception as e:
        print(f"❌ Error crítico durante el respaldo: {e}")

# Ejecutar la función para crear tus respaldos en Visual Studio
generar_respaldo_total_bd()