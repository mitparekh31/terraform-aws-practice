
output "alb_dns" {
  description = "Application Load Balancer DNS name"
  value       = aws_lb.alb.dns_name
}

output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.myvpc.id
}

output "instance_ids" {
  description = "Created EC2 instance IDs"
  value       = aws_instance.myec2s[*].id
}

output "target_group_arn" {
  description = "Application target group ARN"
  value       = aws_lb_target_group.tg.arn
}

output "nat_gateway_id" {
  description = "Created NAT Gateway ID"
  value       = aws_nat_gateway.mynatgw.id
}
