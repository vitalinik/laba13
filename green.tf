resource "aws_launch_template" "green" {
  name_prefix = "green-"

  image_id      = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  user_data = base64encode(<<EOF
#!/bin/bash
yum install -y httpd
systemctl start httpd
echo "<h1>Green Environment</h1>" > /var/www/html/index.html
EOF
  )

  vpc_security_group_ids = [data.aws_security_group.http.id]
}