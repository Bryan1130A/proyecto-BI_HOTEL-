import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine
from sklearn.linear_model import LinearRegression
import numpy as np

# Conexión a Data Warehouse
engine = create_engine(
    "postgresql://hoteluser:hotel123@localhost:5452/datawarehouse"
)

query = """
SELECT
    fecha,
    puntuacion
FROM dw.fact_encuestas
ORDER BY fecha;
"""

df = pd.read_sql(query, engine)

df["fecha"] = pd.to_datetime(df["fecha"])

mensual = (
    df.groupby(df["fecha"].dt.to_period("M"))["puntuacion"]
    .mean()
    .reset_index()
)

mensual["fecha"] = mensual["fecha"].dt.to_timestamp()
mensual["Mes"] = range(1, len(mensual) + 1)

X = mensual[["Mes"]]
y = mensual["puntuacion"]

modelo = LinearRegression()
modelo.fit(X, y)

futuro = np.arange(1, len(mensual) + 13).reshape(-1, 1)
pred = modelo.predict(futuro)

plt.figure(figsize=(10, 5))

plt.scatter(
    mensual["Mes"],
    y,
    color="blue",
    label="Datos históricos"
)

plt.plot(
    futuro,
    pred,
    color="red",
    linewidth=2,
    label="Regresión"
)

plt.scatter(
    futuro[-12:],
    pred[-12:],
    color="green",
    marker="x",
    s=100,
    label="Predicción futura"
)

plt.title("Predicción de Satisfacción del Cliente")
plt.xlabel("Mes")
plt.ylabel("Puntuación promedio")
plt.grid(True)
plt.legend()

plt.tight_layout()
plt.savefig("prediccion_satisfaccion.png", dpi=300)

print("Imagen creada: prediccion_satisfaccion.png")