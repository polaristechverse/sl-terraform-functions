resource "aws_instance" "DemoProdPublicInstance" {
  count                       = var.env == "Dev" ? 1 : 3
  ami                         = var.ami
  key_name                    = var.key
  instance_type               = var.instance_type
  subnet_id                   = element(aws_subnet.DemoProdPublicSubnets.*.id, count.index)
  vpc_security_group_ids      = [aws_security_group.DemoProdSG.id]
  associate_public_ip_address = true
  tags = {
    "Name" = "${var.vpc_name}-Public-WebServer-${count.index + 1}"
  }
  user_data = <<EOF
#!/bin/bash
apt update -y
apt install nginx -y
service nginx start
sudo apt install git -y
sudo git clone -b test https://github.com/chaitanyadurgasoft/website.git
sudo rm -rf /var/www/html/index.nginx-debian.html
sudo cp website/index.html /var/www/html/
sudo cp website/aws.png  /var/www/html/
sudo cp website/cloud.jpg /var/www/html/
echo "<h1><center>${var.vpc_name}-WebServer-${count.index + 1}</center></h1>" >> /var/www/html/index.nginx-debian.html
echo "*************************************************************"
EOF
}
