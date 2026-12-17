
# ===================================
# 1. VPC
# ===================================

resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr_block

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.environment}-vpc"
  }
}


# ===================================
# 2. PUBLIC SUBNETS
# ===================================

resource "aws_subnet" "public_subnet_1" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.public_subnet[0]
  availability_zone = var.availability_zone[0]

  map_public_ip_on_launch = true

  tags = {
    Name = "${var.environment}-public-subnet-1"
    Tier = "Public"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.public_subnet[1]
  availability_zone = var.availability_zone[1]

  map_public_ip_on_launch = true

  tags = {
    Name = "${var.environment}-public-subnet-2"
    Tier = "Public"
  }
}


# ===================================
# 3. PRIVATE SUBNETS
# ===================================

resource "aws_subnet" "private_subnet_1" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.private_subnet[0]
  availability_zone = var.availability_zone[0]

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.environment}-private-subnet-1"
    Tier = "Private"
  }
}

resource "aws_subnet" "private_subnet_2" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.private_subnet[1]
  availability_zone = var.availability_zone[1]

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.environment}-private-subnet-2"
    Tier = "Private"
  }
}


# ===================================
# 4. INTERNET GATEWAY
# ===================================

resource "aws_internet_gateway" "myigw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "${var.environment}-igw"
  }
}


# ===================================
# 5. PUBLIC ROUTE TABLE
# ===================================

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }

  tags = {
    Name = "${var.environment}-public-rt"
  }
}


# ===================================
# 6. PRIVATE ROUTE TABLE
# ===================================

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "${var.environment}-private-rt"
  }
}


# ===================================
# 7. PUBLIC ROUTE ASSOCIATIONS
# ===================================

resource "aws_route_table_association" "public_route_assoc_1" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_route_assoc_2" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}


# ===================================
# 8. PRIVATE ROUTE ASSOCIATIONS
# ===================================

resource "aws_route_table_association" "private_route_assoc_1" {
  subnet_id      = aws_subnet.private_subnet_1.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_route_assoc_2" {
  subnet_id      = aws_subnet.private_subnet_2.id
  route_table_id = aws_route_table.private_rt.id
}


# ===================================
# 9. ELASTIC IP
# ===================================

resource "aws_eip" "myeip" {
  domain = "vpc"

  tags = {
    Name = "${var.environment}-eip"
  }
}


# ===================================
# 10. NAT GATEWAY
# ===================================

resource "aws_nat_gateway" "mynatgw" {
  allocation_id = aws_eip.myeip.id

  subnet_id = aws_subnet.public_subnet_1.id

  depends_on = [
    aws_route_table_association.public_route_assoc_1
  ]

  tags = {
    Name = "${var.environment}-nat-gateway"
  }
}


# ===================================
# 11. PRIVATE NAT ROUTE
# ===================================

resource "aws_route" "private_nat_route" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"

  nat_gateway_id = aws_nat_gateway.mynatgw.id
}
  