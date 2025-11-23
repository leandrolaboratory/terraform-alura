terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region = "us-west-1"  // ficar atento à região
}

resource "aws_instance" "app_server" {
  ami           = "ami-03978d951b279ec0b"  //o ID da AMI pode variar conforme a região
  instance_type = "t2.micro"
  key_name = "iac-terraform-alura"  // substituir pelo nome do par de chaves criado na AWS, (não é o nome do arquivo .pem, mas sim o nome do par de chaves que está na AWS)
  tags = {
    Name = "aprendendo-terraform"
  }
}
