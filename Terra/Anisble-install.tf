
resource "null_resource" "install_ansible" {

  triggers = {
    instance_id = aws_instance.example["control-node-ubuntu"].id
    public_ip   = aws_instance.example["control-node-ubuntu"].public_ip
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
      "sudo apt-get update -y",
      "sudo apt install software-properties-common -y",
      "sudo add-apt-repository --yes --update ppa:ansible/ansible -y",
      "sudo apt-get install -y ansible -y",
      "ansible --version"
    ]
  }
}
