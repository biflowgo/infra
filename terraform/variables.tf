variable "do_api_token" {
  type        = string
  description = "Token de la API de DigitalOcean (usar variable de entorno TF_VAR_do_api_token)"
  sensitive   = true
}

variable "region" {
  type    = string
  default = "nyc3"
}

variable "node_size"  {
  type    = string
  default = "s-2vcpu-4gb" 
}

variable "node_count"  {
  type    = number
  default = 2
}

variable "environment" {
  type    = string
  default = "development"
}

variable "do_project_name" {
  type    = string
  default = "BiflowGO"
}