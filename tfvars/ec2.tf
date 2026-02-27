resource "aws_instance" "terraform" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.allow.id]

    tags = merge(
        local.common_tags,
        {
            Name = "${local.common_name}-tfvars-multi-demo"
        }
    )
  
}

resource "aws_security_group" "allow" {
    name = "${local.common_name}-tfvars-multi-demo"
    description = "allows-all-traffic"

    egress  {
        from_port = 0 #from port 0 to to port 0 means all ports
        to_port = 0 
        protocol = "-1" # -1 means all protocols
        cidr_blocks = ["0.0.0.0/0"] # internet

    }

        ingress  {
        from_port = 0 #from port 0 to to port 0 means all ports
        to_port = 0 
        protocol = "-1" # -1 means all protocols
        cidr_blocks = ["0.0.0.0/0"] # internet

    }

  
  tags = merge(
    local.common_tags,
    {
        Name = "${local.common_name}-tf-vars-multi-demo"
    }
  )
}