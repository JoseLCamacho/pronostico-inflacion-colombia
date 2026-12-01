# Pronóstico de la inflación en Colombia

**Modelos ARMA, SARIMA y GARCH sobre la inflación mensual (2001–2026) y pronóstico para noviembre de 2026.**

![R](https://img.shields.io/badge/R-4.x-276DC3?logo=r&logoColor=white)
![Quarto](https://img.shields.io/badge/Quarto-informe-75AADB)
![Datos](https://img.shields.io/badge/datos-Banco%20de%20la%20Rep%C3%BAblica-0b5394)
![Licencia](https://img.shields.io/badge/licencia-MIT-green)

> **English summary.** Box-Jenkins and conditional-volatility models for Colombia's monthly CPI
> inflation (2001–2026). Includes Bai-Perron structural break tests, unit-root and seasonality
> tests, ARMA + seasonal dummies vs. SARIMA, ARCH/GARCH estimated by custom maximum likelihood,
> residual diagnostics, an out-of-sample evaluation against a random walk (Theil's U
> decomposition) and a fan chart for the November 2026 forecast. Data come straight from the
> Central Bank of Colombia and can be refreshed with one script.

---

## Resultado principal

| Pronóstico para noviembre de 2026 | Inflación mensual | Inflación anual implícita |
|---|---:|---:|
| ARMA(1,2) + dummies + GARCH(1,1) | 0,29 % | **6,53 %** (IC 95 %: 6,18 % – 6,88 %) |

- **El modelo le gana a la caminata aleatoria fuera de muestra:** en los 12 meses de prueba
  (noviembre de 2025 a octubre de 2026), la raíz del error cuadrático medio es 0,16 frente a
  0,32. Es decir, el error se reduce a la mitad.
- **La volatilidad de la inflación no es constante:** el GARCH(1,1) mejora significativamente
  el ajuste frente al modelo de varianza constante (razón de verosimilitud = 16,2; p < 0,001).
  Un choque de volatilidad tarda unos 5 meses en disiparse a la mitad.
- **La estacionalidad es determinística:** las dummies mensuales son significativas (F = 26,7) y las
  pruebas de Canova-Hansen y OCSB no piden diferencia estacional.
- **La muestra arranca en 2001 por una razón:** la prueba de Bai-Perron encuentra un quiebre en
  la media de la inflación mensual en junio de 1998, en la transición hacia el esquema de
  inflación objetivo.

![Gráfico de abanico del pronóstico de noviembre de 2026](docs/img/fan_chart_nov2026.png)

![Inflación anual en Colombia desde 1955 con hitos históricos](docs/img/linea_tiempo_inflacion.png)

## Método

| Etapa | Qué se hace |
|---|---|
| Descriptivo | Inflación anual 1955–2026 por década, distribución y línea de tiempo con hitos |
| Quiebres | Bai-Perron sobre la inflación mensual desde 1990 (BIC) |
| Estacionariedad | ADF (tres especificaciones y pruebas φ), Phillips-Perron, KPSS |
| Estacionalidad | F de dummies mensuales, Canova-Hansen, OCSB |
| Identificación | FAC/FACP y rejilla de modelos por AIC/BIC |
| Modelos | ARMA(1,2) + 11 dummies mensuales; SARIMA(1,0,0)(1,0,1)₁₂ |
| Validación | Media cero, Ljung-Box, ARCH-LM, Jarque-Bera, Shapiro-Wilk, raíces de los polinomios |
| Volatilidad | ARCH(1), GARCH(1,1) normal y t de Student, estimados por máxima verosimilitud con un filtro propio |
| Pronóstico | Estático a un paso, evaluación fuera de muestra (RECM, EAM, U de Theil y su descomposición) y gráfico de abanico |

## Datos

[`data/ipc_banrep.csv`](data/ipc_banrep.csv): índice de precios al consumidor (base
diciembre 2018 = 100) e inflación anual, mensuales desde julio de 1954. Fuente: DANE, series
15000 y 15270 del graficador del Banco de la República.

Para actualizar la base con el último dato publicado:

```bash
Rscript scripts/actualizar_datos.R
```

## Cómo replicarlo

```bash
Rscript scripts/actualizar_datos.R     # opcional: trae el último dato
quarto render analisis_inflacion.qmd   # genera el informe HTML y output/
```

El informe instala los paquetes que falten. Las figuras y las tablas de pronóstico y evaluación
quedan en `output/`.

## Estructura

```
├── analisis_inflacion.qmd       # análisis completo (Quarto)
├── data/ipc_banrep.csv          # IPC e inflación anual, 1954–2026
├── scripts/actualizar_datos.R   # descarga del Banco de la República
└── docs/img/                    # figuras del README
```

## Autor

**José Luis Camacho Mazabuel**. Economista, Maestría en Economía Aplicada (Universidad del Valle).
[LinkedIn](https://linkedin.com/in/jose-camacho-933141272) · [GitHub](https://github.com/JoseLCamacho)
