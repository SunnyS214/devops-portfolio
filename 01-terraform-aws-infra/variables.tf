variable "region" {
  description = "aws region"
  type        = string
  default     = "ap-south-1"
}

variable "my_ip" {
  description = "my ip for ssh"
  type        = string
}

variable "ami_id" {
  description = "ubuntu_ami_id"
  type        = string
}


variable "key_name" {
  description = "pem key"
  type        = string
}

variable "instance_type" {
  description = "instance type"
  type        = string
  default     = "t3.micro"
}



variable "bucket_name" {
  description = " s3 bucket name "
  type        = string

}