output "mssql_managed_instance_id" {
  value       = module.sql_instance.mssql_managed_instance_id
  description = "ID of the SQL Managed Instance."
}

output "mssql_managed_instance_fqdn" {
  value       = module.sql_instance.mssql_managed_instance_fqdn
  description = "FQDN of the SQL Managed Instance."
}
