import urllib
from sqlalchemy import create_engine

def get_engine():

    params = urllib.parse.quote_plus(
        "DRIVER={ODBC Driver 17 for SQL Server};"
        "SERVER=localhost;"
        "DATABASE="mibase";"
        "UID="miusuario";"
        "PWD=""micontraseña"""
    )

    return create_engine(
        "mssql+pyodbc:///?odbc_connect=" + params
    )