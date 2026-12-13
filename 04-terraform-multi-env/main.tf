module "development-env-resources" {
    
    source = "./infra-bluerpint"

    instance_count = 1
    instance_type = "t3.micro"
    environment = "development"
    availability_zone = ["ap-south-1a","ap-south-1b"]
    vpc_cidr_block = "10.0.0.0/16"
    public_subnet = ["10.0.1.0/24","10.0.2.0/24"]
    private_subnet = [
        "10.0.11.0/24",
        "10.0.12.0/24"
    ]
    volume_size = 10
    aws_eip = ["10.0.0.0/24"]
}

module "production-env-resources" {
    
    source = "./infra-bluerpint"

    instance_count = 2
    instance_type = "t3.micro"
    environment = "production"
    availability_zone = ["ap-south-1a","ap-south-1b"]
    vpc_cidr_block = "10.0.0.0/16"
    public_subnet = ["10.0.1.0/24","10.0.2.0/24"]
    private_subnet = [
        "10.0.11.0/24",
        "10.0.12.0/24"
    ]
    volume_size = 20
    aws_eip = ["10.0.0.0/24"]
}