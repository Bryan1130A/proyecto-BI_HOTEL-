library(DBI)
library(RPostgres)

con <- dbConnect(
  RPostgres::Postgres(),
  host="localhost",
  port=5452,
  dbname="datawarehouse",
  user="hoteluser",
  password="hotel123"
)

ventas <- dbGetQuery(con,"
SELECT fecha,
SUM(total_reserva) total
FROM fact_reserva
GROUP BY fecha
ORDER BY fecha;
")

modelo <- lm(total~fecha,data=ventas)

summary(modelo)

dbDisconnect(con)