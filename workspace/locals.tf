locals {
  environment = lookup(var.environment, terraform.workspace)
  #common_name = "${var.project}-${var.environment}"
  common_name = "${var.project}-${terraform.workspace}"
   common_tags = {

        Terraform = "true"
        Project = var.project 
    }
  
}
