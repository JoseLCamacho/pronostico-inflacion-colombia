# ==============================================================================
# Descarga del Banco de la República el índice del IPC (serie 15000) y la inflación
# anual (serie 15270) y actualiza data/ipc_banrep.csv con el último dato publicado.
# Uso (desde la raíz del proyecto):  Rscript scripts/actualizar_datos.R
# ==============================================================================
if (!requireNamespace("jsonlite", quietly = TRUE)) install.packages("jsonlite")

url_serie <- function(id) paste0(
  "https://suameca.banrep.gov.co/estadisticas-economicas-back/rest/",
  "estadisticaEconomicaRestService/consultaInformacionSerieXTipoDato?tipoDato=0&cantDatos=5000&idSerie=", id)

leer_serie <- function(id, nombre) {
  datos <- jsonlite::fromJSON(url_serie(id))$data[[1]]
  fecha <- as.Date(as.POSIXct(datos[, 1] / 1000, origin = "1970-01-01", tz = "America/Bogota"))
  out <- data.frame(fecha = as.Date(format(fecha, "%Y-%m-01")), valor = datos[, 2])
  names(out)[2] <- nombre
  out
}

ipc <- merge(leer_serie(15000, "indice_ipc"), leer_serie(15270, "inflacion_anual"),
             by = "fecha", all = TRUE)
ipc <- ipc[order(ipc$fecha), ]

stopifnot(!anyDuplicated(ipc$fecha), all(diff(ipc$fecha) <= 31))
write.csv(ipc, "data/ipc_banrep.csv", row.names = FALSE, na = "")
cat("Datos actualizados:", format(min(ipc$fecha), "%b-%Y"), "a", format(max(ipc$fecha), "%b-%Y"),
    "(", nrow(ipc), "meses )\n")
