# Create a security group using the default VPC in us-west-1.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.50.0"
    }
  }
  backend "s3" {
    bucket       = "iac-orchestrator-state-7aa9ae6b"
    key          = "basic/ec2/security_group/terraform.tfstate"
    region       = "us-west-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-west-1"
}

resource "aws_security_group" "this" {
  name        = "allow_tls"
}

resource "aws_vpc_security_group_ingress_rule" "this" {
  security_group_id = aws_security_group.this.id
  ip_protocol       = "-1"
  cidr_ipv4         = "10.0.0.0/16"
}
