variable "project_name" {
  description = "Nombre corto del proyecto, usado para nombrar recursos."
  type        = string
}

variable "environment" {
  description = "Ambiente de trabajo, por ejemplo dev o prod."
  type        = string
}

variable "vpc_id" {
  description = "ID de la VPC donde se crean las instancias."
  type        = string
}

variable "private_app_subnet_ids" {
  description = "IDs de las subnets privadas de aplicacion."
  type        = list(string)
}

variable "alb_sg_id" {
  description = "ID del Security Group del ALB."
  type        = string
}

variable "target_group_arn" {
  description = "ARN del Target Group del ALB."
  type        = string
}

variable "ami_id" {
  description = "ID de la AMI usada por las instancias EC2."
  type        = string
}

variable "instance_type" {
  description = "Tipo de instancia EC2."
  type        = string
  default     = "t2.micro"
}

variable "app_port" {
  description = "Puerto donde escucha la aplicacion."
  type        = number
  default     = 80
}

variable "min_size" {
  description = "Cantidad minima de instancias en el ASG."
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Cantidad deseada de instancias en el ASG."
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Cantidad maxima de instancias en el ASG."
  type        = number
  default     = 4
}

variable "user_data" {
  description = "Script inicial ejecutado al crear cada instancia."
  type        = string
  default     = <<-EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd
echo "<h1>Aplicacion de prueba - obligatorio cloud</h1>" > /var/www/html/index.html
  EOF
}

variable "common_tags" {
  description = "Tags comunes para los recursos."
  type        = map(string)
  default     = {}
}
