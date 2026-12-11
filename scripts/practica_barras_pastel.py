python

# practica_barras_pastel.py — Práctica guiada 4a-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_barras_pastel.py
#
# Requiere: pandas, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # TODO 1: carga data/ventas_diarias.csv en `ventas`
    #         Pista: pd.read_csv("data/ventas_diarias.csv")
    ventas = pd.read_csv("data/ventas_diarias.csv")

    # TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
    #         Pista: value_counts() y value_counts(normalize=True)
    #         Verifica que las absolutas suman 280 y las relativas 1.0.
    dias_region = ventas["region"].value_counts()
    prop_region = ventas["region"].value_counts(normalize=True)

    tabla_region = pd.DataFrame({
        "dias": dias_region,
        "prop": prop_region.round(4),
    })

    dias_sucursal = ventas["sucursal"].value_counts()
    prop_sucursal = ventas["sucursal"].value_counts(normalize=True)

    tabla_sucursal = pd.DataFrame({
        "dias": dias_sucursal,
        "prop": prop_sucursal.round(4),
    })

    assert tabla_region["dias"].sum() == 280
    assert abs(prop_region.sum() - 1.0) < 1e-6
    assert tabla_sucursal["dias"].sum() == 280
    assert abs(prop_sucursal.sum() - 1.0) < 1e-6

    # TODO 3: barras de días por región
    #         - `plot(kind="bar")`
    #         - título, xlabel "Región", ylabel "Días registrados"
    #         - escala desde cero (set_ylim(0, 200))
    #         - guardar con guardar(fig, "barras_dias_region")
    dias_reg_ord = dias_region.sort_values(ascending=False)

    fig, ax = plt.subplots(figsize=(7, 4))
    dias_reg_ord.plot(kind="bar", color=AZUL, edgecolor="white", ax=ax)

    ax.set_title("Días de venta registrados por región")
    ax.set_xlabel("Región")
    ax.set_ylabel("Días registrados")
    ax.set_ylim(0, 200)
    ax.tick_params(axis="x", rotation=0)

    guardar(fig, "barras_dias_region")

    # TODO 4: barras de días por sucursal
    #         - horizontales: `plot(kind="barh")`
    #         - xlabel "Días registrados", xlim 0–60
    #         - guardar con guardar(fig, "barras_dias_sucursal")
    dias_suc_ord = dias_sucursal.sort_values(ascending=True)

    fig, ax = plt.subplots(figsize=(7, 4))
    dias_suc_ord.plot(kind="barh", color=AZUL, edgecolor="white", ax=ax)

    ax.set_title("Días de venta registrados por sucursal")
    ax.set_xlabel("Días registrados")
    ax.set_ylabel("")
    ax.set_xlim(0, 60)

    guardar(fig, "barras_dias_sucursal")

    # TODO 5: volumen por región y por sucursal
    #         Pista: ventas.groupby("region")["ventas"].sum()
    #                ventas.groupby("sucursal")["ventas"].sum()
    #         Calcula también la venta media por día (volumen / días).
    resumen_region = (
        ventas.groupby("region")
        .agg(dias=("ventas", "count"), ventas_usd=("ventas", "sum"))
    )

    resumen_region["prop_dias"] = resumen_region["dias"] / resumen_region["dias"].sum()
    resumen_region["prop_ventas"] = resumen_region["ventas_usd"] / resumen_region["ventas_usd"].sum()
    resumen_region["venta_media_dia"] = resumen_region["ventas_usd"] / resumen_region["dias"]

    resumen_sucursal = (
        ventas.groupby("sucursal")
        .agg(dias=("ventas", "count"), ventas_usd=("ventas", "sum"))
    )

    resumen_sucursal["prop_dias"] = resumen_sucursal["dias"] / resumen_sucursal["dias"].sum()
    resumen_sucursal["prop_ventas"] = resumen_sucursal["ventas_usd"] / resumen_sucursal["ventas_usd"].sum()
    resumen_sucursal["venta_media_dia"] = resumen_sucursal["ventas_usd"] / resumen_sucursal["dias"]

    # TODO 6: barras de volumen
    #         - por región: barras verticales, eje Y "Ventas (USD)",
    #           escala desde cero y separador de miles.
    #         - por sucursal: horizontales y ordenadas por magnitud,
    #           eje X "Ventas (USD)".
    #         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
    miles = FuncFormatter(lambda x, pos: f"{int(x):,}")

    vol_reg_ord = resumen_region["ventas_usd"].sort_values(ascending=False)

    fig, ax = plt.subplots(figsize=(7, 4))
    vol_reg_ord.plot(kind="bar", color=ORO, edgecolor="white", ax=ax)

    ax.set_title("Ventas totales por región")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(0, vol_reg_ord.max() * 1.15)
    ax.yaxis.set_major_formatter(miles)
    ax.tick_params(axis="x", rotation=0)

    guardar(fig, "barras_volumen_region")

    vol_suc_ord = resumen_sucursal["ventas_usd"].sort_values(ascending=True)

    fig, ax = plt.subplots(figsize=(7, 4))
    vol_suc_ord.plot(kind="barh", color=ORO, edgecolor="white", ax=ax)

    ax.set_title("Ventas totales por sucursal")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel("")
    ax.set_xlim(0, vol_suc_ord.max() * 1.15)
    ax.xaxis.set_major_formatter(miles)

    guardar(fig, "barras_volumen_sucursal")

    # TODO 7: pastel de región (2 categorías)
    #         - `plot(kind="pie", autopct="%.1f%%", startangle=90)`
    #         - sin ylabel; título "Proporción de días por región"
    #         - guardar "pastel_dias_region"
    fig, ax = plt.subplots(figsize=(6, 4.5))

    dias_region.plot(
        kind="pie",
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        colors=[AZUL, ORO],
        ylabel="",
        ax=ax,
    )

    ax.set_title("Proporción de días por región")

    guardar(fig, "pastel_dias_region")

    # TODO 8: pastel de sucursal (5 categorías)
    #         - mismo esquema, con la participación por volumen
    #         - guardar "pastel_volumen_sucursal"
    fig, ax = plt.subplots(figsize=(6.5, 4.5))

    resumen_sucursal["ventas_usd"].plot(
        kind="pie",
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        ylabel="",
        ax=ax,
    )

    ax.set_title("Participación en ventas (USD) por sucursal")

    guardar(fig, "pastel_volumen_sucursal")

    # TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
    #         Pista: print(pd.DataFrame({...})) y un print final.
    print("\n--- Tabla de frecuencia: Región ---")
    print(tabla_region)
    print("Suma días:", tabla_region["dias"].sum(), "| Suma prop:", round(prop_region.sum(), 4))

    print("\n--- Tabla de frecuencia: Sucursal ---")
    print(tabla_sucursal)
    print("Suma días:", tabla_sucursal["dias"].sum(), "| Suma prop:", round(prop_sucursal.sum(), 4))

    print("\n--- Tabla comparativa: Región ---")
    print(resumen_region.round(2))

    print("\n--- Tabla comparativa: Sucursal ---")
    print(resumen_sucursal.round(2))

    print(f"Listo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
