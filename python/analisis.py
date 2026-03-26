import pandas as pd
import csv

# Cargar dataset
df = pd.read_csv("train.csv")

# Mostrar primeras filas
print(df.head())

# Dimensiones
print("Dimensiones", df.shape)

#Información general
print(df.info())

# Valores nulos
print("\nValores nulos:")
print(df.isnull().sum())

# Duplicados
print("\nDuplicados:", df.duplicated().sum())

# Convertir Fechas
df["Order Date"] = pd.to_datetime(df["Order Date"], dayfirst=True)
df["Ship Date"] = pd.to_datetime(df["Ship Date"], dayfirst=True)

# Arreglar Postal Code
df["Postal Code"] = df["Postal Code"].fillna(0)
df["Postal Code"] = df["Postal Code"].astype(int).astype(str)

# Renombrar Columnas
df.columns = df.columns.str.lower().str.replace(" ","_").str.replace("-", "_")

# Columnas Nuevas
df["year"] = df["order_date"].dt.year

df["month"] = df["order_date"].dt.month

# Guardar Dataset limpio
# Eliminar saltos de línea ocultos
df = df.replace(r'[\r\n]+', ' ', regex=True)

# Eliminar comillas dobles internas problemáticas
df = df.replace('"', '', regex=True)

# Exportar correctamente
df.to_csv(
    "ventas_limpio.csv",
    index=False,
    encoding="utf-8",
    sep=',',
    quoting=csv.QUOTE_MINIMAL
)

# Verificar cambios
print(df.info())
print("Dimensiones:", df.shape)