library(DBI)
library(RPostgres)

con <- dbConnect(
  RPostgres::Postgres(),
  host = "localhost",
  port = 5452,
  dbname = "datawarehouse",
  user = "hoteluser",
  password = "hotel123"
)

reservas <- dbGetQuery(con,"
SELECT *
FROM fact_reserva;
")

summary(reservas)

dbDisconnect(con)