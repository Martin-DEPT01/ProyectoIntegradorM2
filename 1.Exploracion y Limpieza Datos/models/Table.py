import pandas as pd
from utils import functions as uf
from sqlalchemy import text

# lo siguiente se puede hacer con Factory Method (buscar)

class RawTableFromCSV:

    def __init__(self, filepath: str, tablename: str, engine):
        self.filepath = filepath
        self.tablename = tablename
        self.engine = engine


    def create(self):
        self.df = pd.read_csv(self.filepath)
        create_str = uf.get_create_statement(self.df, self.tablename)

        try:
            with self.engine.connect() as conn:
                # verificar si la tabla existe
                result = conn.execute(text("SELECT tablename FROM pg_catalog.pg_tables WHERE tablename = :tablename;"
                                           ),{"tablename": self.tablename.lower()})
                if result.fetchone():
                    print(f"La tabla {self.tablename} ya existe, se eliminara para crear nuevamente")
                conn.execute(text(f"DROP TABLE IF EXISTS {self.tablename}"))
                conn.execute(text(create_str))
                conn.commit()
                print(f"La tabla {self.tablename} se ha creado exitosamente")

        except Exception as e:
            print(f"Ocurrio un error al querer crear la tabla: {self.tablename}.\n", f"Error: {e}")


    def truncate(self):
        try:
            with self.engine.connect() as conn:
                conn.execute(text(f"TRUNCATE TABLE {self.tablename};"))
                conn.commit()
                print(f"La tabla {self.tablename} fue truncada exitosamente.")

        except Exception as e:
            print(f"Ocurrio un error al querer truncar la tabla: {self.tablename}.\n", f"Error: {e}")


    def load(self):

        # Convertir DataFrame a lista de diccionarios
        registros = self.df.to_dict(orient="records")
        columns = self.df.columns
        # Elimino los registros de la tabla si los hay

        sql = text(f"INSERT INTO {self.tablename} ({", ".join(columns)}) "
                   f"VALUES ({",".join(f" :{col}" for col in columns)})")

        try:
            with self.engine.connect() as conn:
                with_data = conn.execute(text(f"SELECT EXISTS (SELECT 1 FROM {self.tablename});")).scalar() # consulta si hay datos en la tabla
                if with_data:
                    print("Se truncan los datos antes de cargar la tabla.")
                    conn.execute(text(f"TRUNCATE TABLE {self.tablename};")) # trunca la tabla si hay datos
                conn.execute(sql, registros)  # inserción en bulk
                conn.commit()
                print("Los registros fueron insertados correctamente.")

        except Exception as e:
            print(f"Ocurrio un error al querer cargar la tabla: {self.tablename}.\n", f"Error: {e}")
    

    def read(self):
        df = None
        if self.engine is None:
            print("Primero se debe crear la tabla.")
        else:
            try:
                with self.engine.connect() as conn:
                    df = pd.read_sql(text(f"SELECT * FROM {self.tablename}"), conn)

            except Exception as e:
                print(f"No se pudo leer la tabla {self.tablename}.\nError: {e}")

        return df
            

    def drop(self):

        print(f"Se eliminara la tabla {self.tablename}.")
        try:
            with self.engine.connect() as conn:
                conn.execute(text(f"DROP TABLE {self.tablename};"))
                conn.commit()
                print(f"La tabla {self.tablename} fue eliminada exitosamente.")
                self.filepath = self.tablename = self.engine = self.df = None

        except Exception as e:
            print(f"Ocurrio un error al querer eliminar la tabla: {self.tablename}.\n", f"Error: {e}")
