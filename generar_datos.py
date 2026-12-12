import random
import sqlite3

from datetime import date, timedelta
from pathlib import Path
from faker import Faker


# 1. Configuración inicial

random.seed(42)
Faker.seed(42)

fake = Faker("es_ES")

BASE = Path(__file__).resolve().parent
(BASE / "data").mkdir(exist_ok=True)


# 2. Generación de categorías

categorias = [
    (1, "Microcontroladores"),
    (2, "Sensores"),
    (3, "Cables"),
    (4, "Pantallas"),
    (5, "Conectores"),
    (6, "Fuentes de alimentación")
]


# 3. Generación de proveedores

ubicaciones = [
    ("Madrid", "Madrid"),
    ("Tres Cantos", "Madrid"),
    ("Barcelona", "Barcelona"),
    ("Valencia", "Valencia"),
    ("Sevilla", "Sevilla"),
    ("Bilbao", "Bizkaia"),
    ("Málaga", "Málaga"),
    ("Vigo", "Pontevedra"),
    ("Alicante", "Alicante"),
    ("Zaragoza", "Zaragoza")
]

proveedores = []

for i in range(1, 31):

    ciudad, provincia = random.choice(ubicaciones)

    proveedores.append((
        i,
        fake.company(),
        fake.street_address(),
        ciudad,
        provincia
    ))


# 4. Generación de piezas

productos = {
    1: ("Microcontrolador", 5, 45),
    2: ("Sensor", 2, 35),
    3: ("Cable", 1, 15),
    4: ("Pantalla", 8, 120),
    5: ("Conector", 1, 12),
    6: ("Fuente de alimentación", 10, 90)
}

colores = [
    "Negro",
    "Blanco",
    "Gris",
    "Rojo",
    "Azul",
    "Verde"
]

piezas = []

for i in range(1, 101):

    id_categoria = (i - 1) % 6 + 1

    tipo, minimo, maximo = productos[id_categoria]

    precio = random.randint(
        minimo * 100,
        maximo * 100
    ) / 100

    piezas.append((
        i,
        f"{tipo} M{i:03d}",
        random.choice(colores),
        precio,
        id_categoria
    ))


# 5. Generación de suministros

suministros = []

for id_pieza in range(1, 101):

    principal = (id_pieza - 1) % 30 + 1

    posibles = [principal]

    # Las primeras 20 piezas tienen un único proveedor.
    # Las restantes tienen entre 2 y 4 proveedores.

    if id_pieza > 20:

        otros = [
            i for i in range(1, 31)
            if i != principal
        ]

        posibles += random.sample(
            otros,
            random.randint(1, 3)
        )

    # Generamos 30 lotes por cada pieza.

    for lote in range(30):

        id_proveedor = posibles[lote % len(posibles)]

        cantidad = random.randint(10, 500)

        anio = 2025 + lote % 2

        inicio = date(anio, 1, 1)

        fin = (
            date(2025, 12, 31)
            if anio == 2025
            else date(2026, 11, 30)
        )

        fecha = inicio + timedelta(
            days=random.randint(
                0,
                (fin - inicio).days
            )
        )

        suministros.append((
            len(suministros) + 1,
            id_proveedor,
            id_pieza,
            cantidad,
            fecha.isoformat()
        ))


# 6. Creación de la base de datos

conexion = sqlite3.connect(
    BASE / "data" / "shoppy.db"
)

try:

    conexion.execute("PRAGMA foreign_keys = ON")

    esquema = (
        BASE / "sql" / "01_esquema.sql"
    ).read_text(encoding="utf-8-sig")

    conexion.executescript(esquema)


    # 7. Inserción de los datos

    with conexion:

        conexion.executemany(
            "INSERT INTO categorias VALUES (?, ?)",
            categorias
        )

        conexion.executemany(
            "INSERT INTO proveedores VALUES (?, ?, ?, ?, ?)",
            proveedores
        )

        conexion.executemany(
            "INSERT INTO piezas VALUES (?, ?, ?, ?, ?)",
            piezas
        )

        conexion.executemany(
            "INSERT INTO suministros VALUES (?, ?, ?, ?, ?)",
            suministros
        )


    # 8. Comprobación del número de registros

    for tabla in [
        "categorias",
        "proveedores",
        "piezas",
        "suministros"
    ]:

        total = conexion.execute(
            f"SELECT COUNT(*) FROM {tabla}"
        ).fetchone()[0]

        print(f"{tabla}: {total} filas")

    print("Base de datos Shoppy creada correctamente.")

finally:

    conexion.close()
    