
resource "local_file" "ansible_inventory" {

  content = templatefile("${path.module}/inventory.tftpl", {

    amazon_ip   = aws_instance.example["worker-amazon"].public_ip
    ubuntu_ip   = aws_instance.example["worker-ubuntu"].public_ip
    redhat_ip   = aws_instance.example["worker-redhat"].public_ip

    amazon_user = var.instances["worker-amazon"].user
    ubuntu_user = var.instances["worker-ubuntu"].user
    redhat_user = var.instances["worker-redhat"].user

  })

  filename = "${path.module}/hosts"
}
