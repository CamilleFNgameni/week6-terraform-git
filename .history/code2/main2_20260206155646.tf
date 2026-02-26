terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "4.61.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_lightsail_instance" "example" {
  name              = "myserver"
  availability_zone = "us-east-1b"
  blueprint_id      = "amazon_linux_2"
  bundle_id         = "nano_3_0"
  user_data         = "sudo yum install -y httpd && sudo systemctl start httpd && sudo systemctl enable httpd && echo '<h1>Deployed via Terraform</h1>' | sudo tee /var/www/html/index.html"
  key_pair_name = "week3keypair"
  tags = {
    Team = "DevOps"
    env  = "dev"
    created_by = "Terraform"
  }
}


output "my-public-ip" {
  value = aws_lightsail_instance.example.public_ip_address

}

output "My_username" {
  value = aws_lightsail_instance.example.username
  
}

output "my-public-ip" {
  value = aws_lightsail_instance.example.public_ip_address

}

output "My_keypair" {
  value = aws_lightsail_instance.example.key_pair_name
  
}