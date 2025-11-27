from sqlalchemy import create_engine, text
from sqlalchemy.pool import NullPool

#Singleton
class DatabaseConnection:
    _instance = None

    def __new__(cls, db_config: dict):
        if cls._instance is None:
            cls._instance = super(DatabaseConnection, cls).__new__(cls)
            cls._instance._conn_string = None
            cls._instance._engine = None
            cls._instance._session = None
            cls._instance._db_config = db_config
            print("Instancia creada")  # se le puede agregar un metodo de REPRESENTANCION
        else:
            print("Usando instancia existente") 
        return cls._instance
    

    def initialize_connection(self):
        
        try:
            if self._engine is None:
                str_conn =(f"postgresql+psycopg2://{self._db_config["user"]}:{self._db_config["password"]}@{self._db_config["host"]}:"
                           f"{self._db_config["port"]}/")

                pg_str_conn = f"{str_conn}postgres"
                engine_postgres = create_engine(pg_str_conn, pool_pre_ping=True, echo=False, poolclass=NullPool)

                # Abrimos una conexion con autocommit para crear la Base de Datos
                with engine_postgres.connect().execution_options(isolation_level="AUTOCOMMIT") as conn:
                    exists_db = conn.execute(text(
                        "SELECT datname FROM pg_database WHERE datname = :db_name"
                        ),{"db_name": self._db_config["db_name"].lower()}).fetchone()

                    if not exists_db:
                        conn.execute(text(f"CREATE DATABASE {self._db_config["db_name"]}"))
                        print(f"Base de datos {self._db_config["db_name"]} creada...")
                    else:
                        print(f"Base de datos {self._db_config["db_name"]} ya existente...")

                self._conn_string = f"{str_conn}{self._db_config["db_name"]}"
                self._engine = create_engine(self._conn_string, pool_pre_ping=True, echo=False)
                print(f"Conexion a la base {self._db_config["db_name"]} establecida correctamente.")

            else:
                print("Hay una conexion establecida previamente.") # podria imprimir la instancia usando su representacion ":self"

        except Exception as e:
            print(f"Error al crear la base de datos {self._db_config["db_name"]}:\nError: {e}")
            raise
    
    
    def get_engine(self):

        return self._engine


    def close_connection(self):
            
            db = self._db_config["db_name"]
            try:
                self._engine.dispose()
                #self._engine = None
                self._conn_string = None
                self._session = None
                self._db_config = None
                print(f"Conexion a la base {db} cerrada...")
            except Exception as e:
                print(f"No se pudo cerrar la conexion con la base {db} debido al siguiente error:\n{e}")
