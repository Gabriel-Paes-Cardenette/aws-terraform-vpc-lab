output "vpc_id" {
  value = aws_vpc.terraform_vpc.id
}

output "vpc_cidr" {
  value = aws_vpc.terraform_vpc.cidr_block
}