module "vpc" {
  source               = "./modules/vpc"
  name                 = "${var.environment}-app"
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "s3_bucket" {
  source      = "./modules/s3-bucket"
  bucket_name = var.bucket_name
  environment = var.environment
}

module "ec2" {
  source        = "./modules/ec2"
  name          = "${var.environment}-web"
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.public_subnet_ids[0]
  instance_type = var.instance_type
  key_name      = var.ec2_key_name
}
