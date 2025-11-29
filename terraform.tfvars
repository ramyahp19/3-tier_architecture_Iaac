aws_region               = "ap-south-1"
project_name             = "three-tier-app"

vpc_cidr                 = "10.0.0.0/24"
public_subnet_cidr       = "10.0.0.0/25"
private_subnet_cidr      = "10.0.0.128/25"

availability_zone        = "ap-south-1a"

app_server_instance_type = "t3.micro"
db_server_instance_type  = "t3.micro"

key_pair_name            = "webserverkeypair"
