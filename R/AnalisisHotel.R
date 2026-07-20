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

tablas <- dbListTables(con)

print(tablas)

dbDisconnect(con)