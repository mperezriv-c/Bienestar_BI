import streamlit as st
from backend.conexion import get_engine
from vistas.inicio import mostrar_inicio
from vistas.carga import mostrar_carga
from vistas.etl_page import mostrar_etl
from vistas.snowflake_page import mostrar_snowflake
from vistas.ia_page import mostrar_ia_predictiva
from vistas.kpi_page import mostrar_kpis

engine = get_engine()

st.set_page_config(
    page_title="BI Bienestar",
    layout="wide"
)
with open("assets/style.css", encoding="utf-8") as f:
    st.markdown(
        f"<style>{f.read()}</style>",
        unsafe_allow_html=True
    )

if "df" not in st.session_state:
    st.session_state.df = None

menu = st.sidebar.radio(
    "MENÚ",
    [
        "🏠 Inicio",
        "📂 Carga",
        "⚙️ ETL",
        "❄️ Snowflake",
        "🧠 IA",
        "📊 KPIs"
    ]
)

if menu == "🏠 Inicio":
    mostrar_inicio()

elif menu == "📂 Carga":
    mostrar_carga()

elif menu == "⚙️ ETL":
    mostrar_etl(engine)

elif menu == "❄️ Snowflake":
    mostrar_snowflake(engine)

elif menu == "🧠 IA":
    mostrar_ia_predictiva()

elif menu == "📊 KPIs":
    mostrar_kpis()