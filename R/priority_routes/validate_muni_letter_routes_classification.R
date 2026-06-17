source("R/r511.R")

today <- format(Sys.Date(), "%Y-%m-%d")

sample_routes <- data.frame(
  agency_id = c("SF", "SF", "SFMTA", "SF", "AC", "AC"),
  route_short_name = c("J", "N", "T", "14R", "51A", "J"),
  monday = rep(1, 6),
  tuesday = rep(1, 6),
  wednesday = rep(1, 6),
  thursday = rep(1, 6),
  friday = rep(1, 6),
  route_type = rep(3, 6),
  arrival_time = as.POSIXct(
    paste(today, c("08:10:00", "08:20:00", "08:30:00", "08:40:00", "08:50:00", "09:00:00")),
    tz = "UTC"
  ),
  stringsAsFactors = FALSE
)

filtered_routes <- filter_by_time(sample_routes, "06:00:00", "09:59:00")

muni_letter_routes <- c("J", "K", "L", "M", "N", "T")

if (any(filtered_routes$agency_id %in% c("SF", "SFMTA") & filtered_routes$route_short_name %in% muni_letter_routes)) {
  stop("Validation failed: Muni letter routes are still included in bus output.")
}

expected_routes <- c("14R", "51A", "J")
if (!all(expected_routes %in% filtered_routes$route_short_name)) {
  stop("Validation failed: expected non-light-rail bus routes were removed.")
}

cat("PASS: Muni letter routes are excluded from bus classification.\n")
