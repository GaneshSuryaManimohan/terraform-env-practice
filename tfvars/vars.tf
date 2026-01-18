variable "instance_name" {
  type = map(string)
  # default = {
  #   db-dev = "t3.small"
  #   backend-dev = "t3.small"
  #   frontend-dev = "t3.micro"
  # }
}

variable "environment" {
  # default = "dev"
}

variable "common_tags" {
  type = map
  default = {
    Project = "Expense"
    Createdby = "Terraform"
  }
}

variable "domain_name" {
  default = "surya-devops.site"
}

variable "zone_id" {
  default = "Z0312601O3LJV4TYIONT"
}