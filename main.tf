# VPC MODULE
module "VPC" {
  source = "./modules/VPC"
}

# S3 MODULE
module "S3" {
  source = "./modules/S3"

  bucket = var.bucket
}

# EC2 MODULE
module "EC2" {
  source = "./modules/EC2"

  vpc_id                = module.VPC.vpc_id
  subnet_id             = module.VPC.public_subnet_id
  bucket_arn            = module.S3.bucket_arn
  instance_profile_name = module.S3.instance_profile_name

  aws_ami       = var.aws_ami
  instance_type = var.instance_type
  key_name      = var.key_name
  instance_name = var.instance_name
}

# RDS MODULE
module "RDS" {
  source = "./modules/RDS"

  vpc_id                = module.VPC.vpc_id
  subnet_ids            = module.VPC.private_subnet_ids
  ec2_security_group_id = module.EC2.security_group_id

  username             = var.db_username
  password             = var.db_password
  engine               = var.engine
  instance_class       = var.instance_class
  allocated_storage    = var.allocated_storage
  skip_final_snapshot  = var.skip_final_snapshot
}
