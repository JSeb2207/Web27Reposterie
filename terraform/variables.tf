# Definimos las variables para no hardcodear todo si es posible
variable "vpc_id" {
  default = "vpc-03b4965a077441f3b"
}

variable "subnet_id" {
  default = "subnet-09a9c5ac411f4368e"
}

variable "subnet_id_2" {
  default = "subnet-011052e8c917f684f"
}

variable "ami_id" {
  default = "ami-02dfbd4ff395f2a1b" # Amazon Linux 2023
}

variable "key_name" {
  default = "vockey"
}

variable "instance_type" {
  default = "t3.micro"
}
