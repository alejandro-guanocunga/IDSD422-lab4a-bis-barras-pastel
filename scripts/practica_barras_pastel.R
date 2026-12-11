# practica_barras_pastel.R — Práctica guiada 4a-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_barras_pastel.R
#
# Requiere: ggplot2, dplyr, scales.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"; ORO <- "#8a6d1f"
dir.create("figuras", showWarnings = FALSE)


guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_diarias.csv en `ventas`
#         Pista: read.csv("data/ventas_diarias.csv")
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_diarias.csv", stringsAsFactors = FALSE)


# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
#         Pista: count(region) |> mutate(prop = n / sum(n))
#         Verifica que las absolutas suman 280 y las relativas 1.0.
# ---------------------------------------------------------------------------
tabla_region <- ventas |>
  count(region, name = "dias") |>
  mutate(prop = dias / sum(dias))

tabla_sucursal <- ventas |>
  count(sucursal, name = "dias") |>
  mutate(prop = dias / sum(dias))

stopifnot(sum(tabla_region$dias) == 280, abs(sum(tabla_region$prop) - 1) < 1e-6)
stopifnot(sum(tabla_sucursal$dias) == 280, abs(sum(tabla_sucursal$prop) - 1) < 1e-6)


# ---------------------------------------------------------------------------
# TODO 3: barras de días por región
#         - geom_col() con reorder(region, -n)
#         - labs(title, x = "Región", y = "Días registrados")
#         - escala desde cero: scale_y_continuous(limits = c(0, 200))
#         - guardar con guardar(p, "barras_dias_region")
# ---------------------------------------------------------------------------
p_dias_region <- ggplot(tabla_region, aes(x = reorder(region, -dias), y = dias)) +
  geom_col(fill = AZUL, color = "white") +
  labs(
    title = "Días de venta registrados por región",
    x = "Región",
    y = "Días registrados"
  ) +
  scale_y_continuous(limits = c(0, 200), expand = expansion(mult = c(0, 0.02))) +
  theme_minimal()

guardar(p_dias_region, "barras_dias_region")


# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal
#         - horizontales: aes(x = n, y = reorder(sucursal, n)) + geom_col()
#         - x = "Días registrados", y = NULL
#         - scale_x_continuous(limits = c(0, 60))
#         - guardar "barras_dias_sucursal"
# ---------------------------------------------------------------------------
p_dias_sucursal <- ggplot(tabla_sucursal, aes(x = dias, y = reorder(sucursal, dias))) +
  geom_col(fill = AZUL, color = "white") +
  labs(
    title = "Días de venta registrados por sucursal",
    x = "Días registrados",
    y = NULL
  ) +
  scale_x_continuous(limits = c(0, 60), expand = expansion(mult = c(0, 0.02))) +
  theme_minimal()

guardar(p_dias_sucursal, "barras_dias_sucursal")


# ---------------------------------------------------------------------------
# TODO 5: volumen por región y por sucursal
#         Pista: group_by(region) |> summarise(ventas = sum(ventas))
#                group_by(sucursal) |> summarise(ventas = sum(ventas))
#         Calcula también la venta media por día (volumen / días).
# ---------------------------------------------------------------------------
resumen_region <- ventas |>
  group_by(region) |>
  summarise(
    dias = n(),
    ventas_usd = sum(ventas),
    .groups = "drop"
  ) |>
  mutate(
    prop_dias = dias / sum(dias),
    prop_ventas = ventas_usd / sum(ventas_usd),
    venta_media_dia = ventas_usd / dias
  )

resumen_sucursal <- ventas |>
  group_by(sucursal) |>
  summarise(
    dias = n(),
    ventas_usd = sum(ventas),
    .groups = "drop"
  ) |>
  mutate(
    prop_dias = dias / sum(dias),
    prop_ventas = ventas_usd / sum(ventas_usd),
    venta_media_dia = ventas_usd / dias
  )


# ---------------------------------------------------------------------------
# TODO 6: barras de volumen
#         - por región: geom_col(), eje Y "Ventas (USD)",
#           escala desde cero y labels = label_comma().
#         - por sucursal: horizontales y ordenadas por magnitud,
#           eje X "Ventas (USD)".
#         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
# ---------------------------------------------------------------------------
p_vol_region <- ggplot(resumen_region, aes(x = reorder(region, -ventas_usd), y = ventas_usd)) +
  geom_col(fill = ORO, color = "white") +
  labs(
    title = "Ventas totales por región",
    x = "Región",
    y = "Ventas (USD)"
  ) +
  scale_y_continuous(
    limits = c(0, max(resumen_region$ventas_usd) * 1.15),
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.02))
  ) +
  theme_minimal()

guardar(p_vol_region, "barras_volumen_region")

p_vol_sucursal <- ggplot(resumen_sucursal, aes(x = ventas_usd, y = reorder(sucursal, ventas_usd))) +
  geom_col(fill = ORO, color = "white") +
  labs(
    title = "Ventas totales por sucursal",
    x = "Ventas (USD)",
    y = NULL
  ) +
  scale_x_continuous(
    limits = c(0, max(resumen_sucursal$ventas_usd) * 1.15),
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.02))
  ) +
  theme_minimal()

guardar(p_vol_sucursal, "barras_volumen_sucursal")


# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías)
#         - geom_col(width = 1) + coord_polar("y") + theme_void()
#         - etiquetas con percent(prop, accuracy = 0.1) y geom_text()
#         - guardar "pastel_dias_region"
#         - En el informe: ¿aporta algo frente a las barras?
# ---------------------------------------------------------------------------
pastel_region_df <- tabla_region |>
  arrange(desc(region)) |>
  mutate(
    pos = cumsum(prop) - 0.5 * prop,
    etiqueta = percent(prop, accuracy = 0.1)
  )

p_pastel_region <- ggplot(pastel_region_df, aes(x = "", y = prop, fill = region)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y") +
  geom_text(aes(y = pos, label = etiqueta), color = "white", size = 3.8) +
  scale_fill_manual(values = c(AZUL, ORO)) +
  labs(title = "Proporción de días por región", fill = "Región") +
  theme_void()

guardar(p_pastel_region, "pastel_dias_region")


# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías)
#         - mismo esquema, con la participación por volumen
#         - guardar "pastel_volumen_sucursal"
#         - En el informe: ¿se distingue la porción mayor de la segunda?
# ---------------------------------------------------------------------------
pastel_suc_df <- resumen_sucursal |>
  arrange(desc(sucursal)) |>
  mutate(
    pos = cumsum(prop_ventas) - 0.5 * prop_ventas,
    etiqueta = percent(prop_ventas, accuracy = 0.1)
  )

p_pastel_sucursal <- ggplot(pastel_suc_df, aes(x = "", y = prop_ventas, fill = sucursal)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y") +
  geom_text(aes(y = pos, label = etiqueta), color = "black", size = 3.2) +
  labs(title = "Participación en ventas (USD) por sucursal", fill = "Sucursal") +
  theme_void()

guardar(p_pastel_sucursal, "pastel_volumen_sucursal")


# ---------------------------------------------------------------------------
# TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
#         Pista: print(...) y cat("Listo: revisa los gráficos en figuras/\n")
# ---------------------------------------------------------------------------
cat("\n--- Tabla de frecuencia: Región ---\n")
print(tabla_region)
cat("Suma días:", sum(tabla_region$dias), "| Suma prop:", sum(tabla_region$prop), "\n")

cat("\n--- Tabla de frecuencia: Sucursal ---\n")
print(tabla_sucursal)
cat("Suma días:", sum(tabla_sucursal$dias), "| Suma prop:", sum(tabla_sucursal$prop), "\n")

cat("\n--- Tabla comparativa: Región ---\n")
print(resumen_region)

cat("\n--- Tabla comparativa: Sucursal ---\n")
print(resumen_sucursal)

cat("Listo: revisa los gráficos en figuras/\n")
```[cite: 4, 5]

### Para ahorrar pasos al subir
Si ya tienes tu versión en Python lista y solo quieres dejar el script de R en `scripts/practica_barras_pastel.R` para el bonus de segundo lenguaje[cite: 4, 5], puedes pegarlo directo en GitHub (editando el archivo en la web o con un solo `git add scripts/practica_barras_pastel.R && git commit && git push`) sin tener que volver a tocar las figuras si ya están generadas.

¿Vas a ejecutar este script de R o ya te queda solo armar `informe.md` y pasarlo a PDF[cite: 2, 4]?
