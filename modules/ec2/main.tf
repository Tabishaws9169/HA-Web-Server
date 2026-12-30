resource "aws_instance" "web" {
  count                       = length(var.ec2_names)
  ami                         = data.aws_ami.amzn-linux-2023-ami.id
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [var.sg_id]
  associate_public_ip_address = true
  subnet_id                   = var.subnet_id[count.index]
  availability_zone           = data.aws_availability_zones.available.names[count.index]
  user_data                   = <<-EOF
    #!/bin/bash

    dnf -y install httpd

    # Retrieve metadata token
    TOKEN=$(curl -fsS -X PUT "http://169.254.169.254/latest/api/token" \
      -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

    # Retrieve private IP
    PRIVATE_IP=$(curl -fsS \
      -H "X-aws-ec2-metadata-token: $TOKEN" \
      http://169.254.169.254/latest/meta-data/local-ipv4)

    # Retrieve public IP
    PUBLIC_IP=$(curl -fsS \
      -H "X-aws-ec2-metadata-token: $TOKEN" \
      http://169.254.169.254/latest/meta-data/public-ipv4)

    # Assign different colors using Terraform
    COLOR="${element(["blue", "green", "red"], count.index)}"

    # Create HTML page
    cat > /var/www/html/index.html <<HTML
    <html>
    <body style="text-align:center; font-family:Arial;">
      <h1 style="color:$COLOR;">${var.ec2_names[count.index]}</h1>
      <h2 style="color:$COLOR;">Private IP: $PRIVATE_IP</h2>
      <h2 style="color:$COLOR;">Public IP: $PUBLIC_IP</h2>
    </body>
    </html>
    HTML

    systemctl enable --now httpd
  EOF
  tags = {
    Name = var.ec2_names[count.index]
  }
}