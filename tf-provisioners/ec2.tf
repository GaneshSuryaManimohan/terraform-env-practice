resource "aws_instance" "ec2" {
  ami = "ami-0220d79f3f480ecf5"
  vpc_security_group_ids = ["sg-0bbdd2b154434fbfd"]
  region = "us-east-1"
  instance_type = "t3.micro"

  # provisioners will run only during creation of resource
  provisioner "local-exec" {
    command = "echo ${self.public_ip} > public_ip.txt" #self is aws_instance.ec2
  }

# this will run the playbook web.yaml on the instance public_ip.txt only when ansible is present on the local machine

#   provisioner "local-exec" {
#     command = "ansible-playbook -i public_ip.txt web.yaml"
#   }

  
# this will run commands on the remote instance and install and start httpd service after the instance is created using below remote-exec provisioner
  connection {
    type = "ssh"
    user = "ec2-user"
    password = "DevOps321"
    host = self.public_ip
  }
  provisioner "remote-exec" {
    inline = [
      "sudo dnf install -y httpd",
      "sudo systemctl start httpd",
      "sudo systemctl enable httpd"
    ]
  }
}