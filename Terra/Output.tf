
# Display EC2 instance IDs
output "instance_ids" {
  description = "IDs of all EC2 instances"

  value = {
    for name, instance in aws_instance.example :
    name => instance.id
  }
}

# Display public IP addresses
output "public_ips" {
  description = "Public IP addresses of EC2 instances"

  value = {
    for name, instance in aws_instance.example :
    name => instance.public_ip
  }
}

# Display private IP addresses
output "private_ips" {
  description = "Private IP addresses of EC2 instances"

  value = {
    for name, instance in aws_instance.example :
    name => instance.private_ip
  }
}

# Display public DNS names
output "public_dns" {
  description = "Public DNS names of EC2 instances"

  value = {
    for name, instance in aws_instance.example :
    name => instance.public_dns
  }
}

# Display instance states
output "instance_states" {
  description = "Current EC2 instance states"

  value = {
    for name, instance in aws_instance.example :
    name => instance.instance_state
  }
}

output "control_node_public_ip" {
  description = "Public IP of Ansible controller"
  value       = aws_instance.example["control-node-ubuntu"].public_ip
}