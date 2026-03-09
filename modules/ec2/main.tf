resource "aws_security_group" "public_vm" {
  name        = "${var.project_name}-${var.environment}-public-vm-sg"
  description = "Allow SSH only from a single trusted IP"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from trusted IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ingress_ip]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-public-vm-sg"
  }
}

resource "aws_security_group" "private_vm" {
  name        = "${var.project_name}-${var.environment}-private-vm-sg"
  description = "Allow SSH only from the public VM"
  vpc_id      = var.vpc_id

  ingress {
    description     = "SSH only from public VM security group"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.public_vm.id]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-private-vm-sg"
  }
}

resource "aws_instance" "public_vm" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_id
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.public_vm.id]
  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-${var.environment}-public-vm"
    Role = "public"
  }
}

resource "aws_instance" "private_vm" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.private_subnet_id
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.private_vm.id]
  associate_public_ip_address = false

  tags = {
    Name = "${var.project_name}-${var.environment}-private-vm"
    Role = "private"
  }
}