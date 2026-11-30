
output "resourse_group_name" {
    value = azurerm_resource_group.task-board-rg.name
  
}

output "resource_group_location" {
  value = azurerm_resource_group.task-board-rg.location
}



#Service Plan

output "service_plan_name" {

    value = azurerm_service_plan.task-board-sp.name 
  
}

output "service_plan_sku_name" {
  
  value =azurerm_service_plan.task-board-sp.sku_name

}


#Web App

output "web_app_name" {
    value = azurerm_linux_web_app.task-board-web-app.name
  
}



#Server

output "server_name" {
  value =azurerm_mssql_server.mssql-server.name 
}



#Data Base

output "data_base_name" {
  
  value = azurerm_mssql_database.sql-db.name

}


output "data_base_sku_name" {
  
  value = azurerm_mssql_database.sql-db.sku_name
}

#Repository

output "repo_url" {
  value = azurerm_app_service_source_control.repository.repo_url
}
output "repo_branch" {
  
  value = azurerm_app_service_source_control.repository.branch
}


