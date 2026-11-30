#Provider

provider "azurerm" {
  features {}
}

#Random integer generator
resource "random_integer" "ri" {
  min = 10000
  max = 99999

}


# Resource group

resource "azurerm_resource_group" "task-board-rg" {
  name     = "${var.resourse_group_name}-${random_integer.ri.result}"
  location = var.resource_group_location
}


# Service plan


resource "azurerm_service_plan" "task-board-sp" {
  name                = "${var.service_plan_name}-${random_integer.ri.result}"
  resource_group_name = azurerm_resource_group.task-board-rg.name
  location            = var.resource_group_location
  os_type             = "Linux"
  sku_name            = var.service_plan_sku_name
}


#Web App

resource "azurerm_linux_web_app" "task-board-web-app" {
  name                = "${var.web_app_name}-${random_integer.ri.result}"
  resource_group_name = azurerm_resource_group.task-board-rg.name
  location            = var.resource_group_location
  service_plan_id     = azurerm_service_plan.task-board-sp.id

  site_config {

    application_stack {
      dotnet_version = "6.0"
    }

    always_on = false
  }

  # Connection with data base 

  connection_string {
    name  = var.connection_string_name
    type  = var.connection_string_type
    value = "Data Source=${azurerm_mssql_server.mssql-server.name}.database.windows.net,1433;Initial Catalog=${azurerm_mssql_database.sql-db.name};User ID=${azurerm_mssql_server.mssql-server.administrator_login};Password=${azurerm_mssql_server.mssql-server.administrator_login_password};Trusted_Connection=False;MultipleActiveResultSets=True;"
  }

}


#MSSQL Server

resource "azurerm_mssql_server" "mssql-server" {
  name                         = "${var.server_name}-${random_integer.ri.result}"
  resource_group_name          = azurerm_resource_group.task-board-rg.name
  location                     = var.resource_group_location
  version                      = "12.0"
  administrator_login          = var.server_administrator_login
  administrator_login_password = var.server_administrator_password


}

#Fire Wall

resource "azurerm_mssql_firewall_rule" "fire-wall-rule" {
  name             = var.fire_wall_rule_name
  server_id        = azurerm_mssql_server.mssql-server.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}


#SQL Data Base

resource "azurerm_mssql_database" "sql-db" {
  name                 = "${var.data_base_name}-${random_integer.ri.result}"
  server_id            = azurerm_mssql_server.mssql-server.id
  collation            = "SQL_Latin1_General_CP1_CI_AS"
  license_type         = "LicenseIncluded"
  max_size_gb          = 2
  sku_name             = var.data_base_sku_name
  zone_redundant       = false
  storage_account_type = "Local"

  #
}


#Repository

resource "azurerm_app_service_source_control" "repository" {
  app_id   = azurerm_linux_web_app.task-board-web-app.id
  repo_url = var.repo_url
  branch   = var.repo_branch
}