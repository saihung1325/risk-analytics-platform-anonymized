# Reference-only Terraform sketch for productionizing this project.
# Use the official Snowflake provider and enterprise approval workflow in a real environment.

resource "snowflake_warehouse" "transform" {
  name           = "BANKING_TRANSFORM_WH"
  warehouse_size = "SMALL"
  auto_suspend   = 120
  auto_resume    = true
}

resource "snowflake_database" "analytics" {
  name = "ICBC_BANKING_ANALYTICS"
}
