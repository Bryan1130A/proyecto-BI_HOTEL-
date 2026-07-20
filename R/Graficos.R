library(DBI)
library(RPostgres)
library(ggplot2)

con <- dbConnect(
  RPostgres::Postgres(),
  host="localhost",
  port=5452,
  dbname="datawarehouse",
  user="hoteluser",
  password="hotel123"
)

datos <- dbGetQuery(con,"
SELECT ciudad,
SUM(total_reserva) total
FROM fact_reserva
GROUP BY ciudad;
")

ggplot(datos,
aes(ciudad,total))+
geom_col()+
theme_minimal()

dbDisconnect(con)