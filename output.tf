output "instance_ip_addr" {
  value = aws_instance.instance.public_ip
}

output "instance_arn" {
  value = aws_instance.instance.arn
}

# output "db_instance_ip_addr" {
#     value = aws_db_instance.db_instance.address
# }

# output "db_instance_arn" {
#     value = aws_db_instance.db_instance.arn
# }

