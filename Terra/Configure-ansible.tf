
resource "null_resource" "configure_ansible_inventory" {

  depends_on = [
    aws_ec2_instance_state.manage_state
  ]

  triggers = {
    controller_id = aws_instance.example["control-node-ubuntu"].id
    controller_ip = aws_instance.example["control-node-ubuntu"].public_ip
    inventory_hash = sha256(local_file.ansible_inventory.content)
  }

  connection {
    type        = "ssh"
    user        = var.instances["control-node-ubuntu"].user
    private_key = file("${path.module}/terraformkey")
    host        = aws_instance.example["control-node-ubuntu"].public_ip
    timeout     = "5m"
  }

  provisioner "remote-exec" {
    inline = [
      "mkdir -p /home/ubuntu/.ssh",
      "sudo mkdir -p /etc/ansible"
    ]
  }

  provisioner "file" {
    source      = "${path.module}/terraformkey"
    destination = "/home/ubuntu/.ssh/terraformkey"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod 600 /home/ubuntu/.ssh/terraformkey",
      "echo '${base64encode(local_file.ansible_inventory.content)}' | base64 -d | sudo tee /etc/ansible/hosts > /dev/null",
      "sudo chmod 644 /etc/ansible/hosts",
      "ansible-inventory -i /etc/ansible/hosts --graph"
    ]
  }
}
