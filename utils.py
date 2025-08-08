import pandas as pd
import psycopg2

class SQLToDataFrame:
    def __init__(self, host: str, dbname: str, user: str, password: str, port: int = 5432):
        """
        Inicializa el objeto con una conexión fija a la base de datos PostgreSQL.
        :param host: Host de la base de datos
        :param dbname: Nombre de la base de datos
        :param user: Usuario
        :param password: Contraseña
        :param port: Puerto (por defecto 5432)
        """
        self.conn = psycopg2.connect(
            host=host,
            dbname=dbname,
            user=user,
            password=password,
            port=port
        )

    def sql_file_to_df(self, sql_file_path: str) -> pd.DataFrame:
        """
        Lee un archivo .sql, ejecuta su consulta y devuelve un DataFrame.
        
        :param sql_file_path: Ruta al archivo SQL
        :return: DataFrame con los resultados de la consulta
        """
        with open(sql_file_path, 'r', encoding='utf-8') as file:
            sql_query = file.read()

        df = pd.read_sql_query(sql_query, self.conn)
        return df

    def query(self, sql_query: str) -> pd.DataFrame:
        """
        Ejecuta una consulta SQL y devuelve un DataFrame.
        
        :param sql_query: Consulta SQL a ejecutar
        :return: DataFrame con los resultados de la consulta
        """
        df = pd.read_sql_query(sql_query, self.conn)
        return df

    def close(self):
        """Cierra la conexión a la base de datos."""
        self.conn.close()


# Ejemplo de uso
if __name__ == "__main__":
    # Crear el objeto con conexión fija a PostgreSQL
    db = SQLToDataFrame(
        host="localhost",
        dbname="nombre_de_tu_db",
        user="tu_usuario",
        password="tu_contraseña",
        port=5432
    )

    # Pasar de archivo SQL a DataFrame
    df = db.sql_file_to_df("ruta/a/tu/archivo.sql")
    print(df.head())

    # Cerrar conexión
    db.close()
