# Módulo Terraform AWS ASG

Este modulo crea la capa de aplicacion. Usa un Auto Scaling Group para levantar
instancias EC2 en subnets privadas de aplicacion.

## Recursos creados

- Security Group de la aplicacion
- Launch Template
- Auto Scaling Group
- Asociacion del ASG con el Target Group del ALB

## Decisiones de red

Las instancias reciben trafico solamente desde el Security Group del ALB, usando
el puerto `app_port`.

La salida queda abierta hacia Internet para que las instancias puedan instalar
paquetes durante el arranque. En la arquitectura completa, esa salida pasa por
el NAT Gateway definido en la red.

## User data

El modulo recibe `user_data` como variable. El valor por defecto instala Apache
y crea una pagina HTML simple de prueba.

El `user_data` por defecto asume una AMI compatible con `yum`, por ejemplo
Amazon Linux. Como las instancias estan en subnets privadas, se necesita NAT
Gateway habilitado para que puedan descargar paquetes durante el arranque.

Este script no incluye secretos y no se conecta todavia con RDS.

## Variables

- `project_name`: nombre corto del proyecto.
- `environment`: ambiente de trabajo.
- `vpc_id`: ID de la VPC.
- `private_app_subnet_ids`: subnets privadas donde se crean las instancias.
- `alb_sg_id`: Security Group del ALB.
- `target_group_arn`: Target Group donde se registran las instancias.
- `ami_id`: AMI usada por el Launch Template.
- `instance_type`: tipo de instancia. Valor por defecto: `t2.micro`.
- `app_port`: puerto de la aplicacion. Valor por defecto: `80`.
- `min_size`: capacidad minima. Valor por defecto: `2`.
- `desired_capacity`: capacidad deseada. Valor por defecto: `2`.
- `max_size`: capacidad maxima. Valor por defecto: `4`.
- `user_data`: script inicial de las instancias.
- `common_tags`: tags comunes para los recursos.

## Outputs

- `asg_name`
- `asg_arn`
- `launch_template_id`
- `launch_template_latest_version`
- `app_sg_id`
