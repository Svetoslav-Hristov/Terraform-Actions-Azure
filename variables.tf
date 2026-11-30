variable "resourse_group_name" {
    type = string
  
}

variable "resource_group_location" {
  type = string
}



#Service Plan

variable "service_plan_name" {

    type = string
  
}

variable "service_plan_sku_name" {
  
  type = string

}


#Web App

variable "web_app_name" {
    type = string
  
}

variable "connection_string_name" {
     type = string
  
}

variable "connection_string_type" {
  type = string
}


#Server

variable "server_name" {
  type = string
}

variable "server_administrator_login" {
  type = string
}

variable "server_administrator_password" {
  type = string
}

#FireWall

variable "fire_wall_rule_name" {
  
  type = string
}

#Data Base

variable "data_base_name" {
  
  type = string

}


variable "data_base_sku_name" {
  
  type = string
}

#Repository

variable "repo_url" {
  type = string
}
variable "repo_branch" {
  
  type = string
}


