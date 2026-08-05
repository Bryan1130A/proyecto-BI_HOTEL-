import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine
from sklearn.linear_model import LinearRegression
import numpy as np

engine = create_engine(
    "postgresql://hoteluser:hotel123@localhost:5434/hotel_operaciones"
)

query = """
SELECT
    fecha_emision,
    monto
FROM operaciones.factura
ORDER BY fecha_emision;
"""

df = pd.read_sql(query, engine)

df["fecha_emision"] = pd.to_datetime(df["fecha_emision"])

mensual = df.groupby(
    df["fecha_emision"].dt.to_period("M")
)["monto"].sum().reset_index()

mensual["Mes"] = range(1, len(mensual)+1)

X = mensual[["Mes"]]
y = mensual["monto"]

modelo = LinearRegression()
modelo.fit(X, y)

futuro = np.arange(1, len(mensual)+13).reshape(-1,1)

pred = modelo.predict(futuro)

plt.figure(figsize=(10,5))

plt.scatter(
    mensual["Mes"],
    y,
    label="Datos históricos"
)

plt.plot(
    futuro,
    pred,
    color="red",
    label="Regresión"
)

plt.scatter(
    futuro[-12:],
    pred[-12:],
    color="green",
    marker="x",
    s=100,
    label="Predicción"
)

plt.title("Predicción de Ingresos")
plt.xlabel("Mes")
plt.ylabel("Ingresos")
plt.legend()

plt.savefig("prediccion_ingresos.png", dpi=300)

print("Imagen creada: prediccion_ingresos.png")