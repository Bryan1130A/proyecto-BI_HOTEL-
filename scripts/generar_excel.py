from faker import Faker
import pandas as pd
import random

fake = Faker("es_ES")

# ==========================
# PROVEEDORES
# ==========================
proveedores = []

for i in range(1, 51):
    proveedores.append({
        "id_proveedor": i,
        "empresa": fake.company(),
        "ciudad": fake.city(),
        "telefono": fake.phone_number(),
        "correo": fake.company_email()
    })

# ==========================
# EMPLEADOS
# ==========================
empleados = []

cargos = [
    "Recepcionista",
    "Gerente",
    "Chef",
    "Mesero",
    "Limpieza",
    "Seguridad",
    "Administrador"
]

for i in range(1, 101):
    empleados.append({
        "id_empleado": i,
        "nombre": fake.name(),
        "cargo": random.choice(cargos),
        "salario": random.randint(600, 2200),
        "fecha_ingreso": fake.date_between("-8y", "today")
    })

# ==========================
# SERVICIOS
# ==========================
servicios = []

nombres = [
    "Spa",
    "Lavandería",
    "Piscina",
    "Gimnasio",
    "Restaurante",
    "Bar",
    "Transporte"
]

for i in range(1, 31):
    servicios.append({
        "id_servicio": i,
        "nombre": random.choice(nombres),
        "precio": round(random.uniform(5, 150), 2),
        "disponible": random.choice(["SI", "NO"])
    })

# ==========================
# MANTENIMIENTO
# ==========================
mantenimientos = []

estados = [
    "Pendiente",
    "En proceso",
    "Finalizado"
]

for i in range(1, 61):
    mantenimientos.append({
        "id_mantenimiento": i,
        "area": fake.word().capitalize(),
        "fecha": fake.date_between("-2y", "today"),
        "costo": round(random.uniform(100, 3000), 2),
        "estado": random.choice(estados)
    })

# ==========================
# EXPORTAR A EXCEL
# ==========================

with pd.ExcelWriter("datos_excel.xlsx", engine="openpyxl") as writer:

    pd.DataFrame(proveedores).to_excel(
        writer,
        sheet_name="proveedores",
        index=False
    )

    pd.DataFrame(empleados).to_excel(
        writer,
        sheet_name="empleados",
        index=False
    )

    pd.DataFrame(servicios).to_excel(
        writer,
        sheet_name="servicios",
        index=False
    )

    pd.DataFrame(mantenimientos).to_excel(
        writer,
        sheet_name="mantenimiento",
        index=False
    )

print("Archivo datos_excel.xlsx generado correctamente.")