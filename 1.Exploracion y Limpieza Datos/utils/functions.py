import pandas as pd
from collections import defaultdict

def get_column_str(column: str, data_type: str):
    
    base_map = {
        "int64": "INTEGER",
        "float64": "REAL",
        "object": "VARCHAR",
        "str": "VARCHAR",
        "bool": "BOOLEAN",
        "datetime64[ns]": "DATE",
        "timedelta64[ns]": "INTERVAL"
    }

    dtype_sql_map = defaultdict(lambda: "VARCHAR", base_map)
    col = column.lower()

    return f"{col} {dtype_sql_map[data_type]}"


def get_create_statement(df: pd.DataFrame, tablename: str):
    col_str = [f"{ get_column_str(col, str(dtype)) }" for col, dtype in df.dtypes.items()]
    sql_string = (f"CREATE TABLE {tablename} (\n"
                  + f"{",\n".join(col_str)}"
                  + "\n);")
    return sql_string