variable "ami_id" {
    type = string
    default = "ami-0220d79f3f480ecf5"
}

variable "project" {
    default = "roboshop" 
  
}

variable "environment" {
    type = map 
    default = {
        dev = "dev"
        prod = "prod"
    }
  
}

variable "instance_type" {
    type = map 
    default = {
        dev = "t3.micro"
        prod = "t2.micro"
    }
  
}

# variable "common_tags" {
#     default = {
#         Terraform = "true"
#         Project = "roboshop"
#     }
  
# }

variable "sg_name" {
    type = string
    default = "allow"
    # optional to inform what is this variable about
    description = "Security Group Name to attach to EC2 instance"
  
}

variable "cidr" {
    type = list 
    default = ["0.0.0.0/0"]
}

variable "ingress_from_port" {
    default = 0
}

variable "ingress_to_port" {
    default = 0
}

variable "egress_from_port" {
    default = 0
}

variable "egress_to_port" {
    default = 0
}

variable "protocol" {
    type = string
    default = "-1"
}