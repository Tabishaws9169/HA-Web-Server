########ALB-SECURITY GROUP###################
#############################################

resource "aws_security_group" "alb_sg" {
  name        = "alb-sg"
  description = "SSH and HTTP in for instances and ALB"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "ALL Allowed out"
    protocol    = -1
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "ALBSecurityGroup"
  }
}

########EC2-SECURITY GROUP###################
#############################################
resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg"
  description = "SSH and HTTP in for instances and ALB"
  vpc_id      = var.vpc_id

  ingress {
    description     = "HTTP"
    from_port       = 80
    to_port         = 80
    protocol        = "TCP"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    description = "ALL Allowed out"
    protocol    = -1
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "EC2SecurityGroup"
  }
}









