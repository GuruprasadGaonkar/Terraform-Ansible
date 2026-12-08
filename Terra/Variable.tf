
variable "instances" {
  description = "Map of instance names to AMI IDs, SSH users, and OS family"



  type = map(object({
    ami           = string
    user          = string
    os_family     = string
    instance_type = string
  }))

  # Default values
  default = {
    "control-node-ubuntu" = {
      ami           = "ami-0389f259f4c545f2e" # Ubuntu Server 24.04 LTS
      user          = "ubuntu"
      os_family     = "ubuntu"
      instance_type = "t2.micro"
    }

    "worker-ubuntu" = {
      ami           = "ami-0389f259f4c545f2e" # Ubuntu Server 24.04 LTS
      user          = "ubuntu"
      os_family     = "ubuntu"
      instance_type = "t2.micro"
    }

    "worker-redhat" = {
      ami           = "ami-09bbde86093fefc05" # RHEL 9
      user          = "ec2-user"
      os_family     = "redhat"
      instance_type = "t2.micro"
    }

    "worker-amazon" = {
      ami           = "ami-03131b864b200af53" # Amazon Linux 2023 - update for your region
      user          = "ec2-user"
      os_family     = "amazon"
      instance_type = "t2.micro"
      # Remaining values are cut off in the screenshot.
    }
  }
}


variable "instance_state" {
  description = "Desired EC2 instance state"
  type        = string
  default     = "running"

  validation {
    condition     = contains(["running", "stopped"], var.instance_state)
    error_message = "Instance state must be running or stopped."
  }
}
