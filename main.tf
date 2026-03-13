# Root main.tf for 3-tier project

# Network module
module "network" {
  source = "./modules/network"
}

# Compute module
module "compute" {
  source           = "./modules/compute"
  vpc_id           = module.network.vpc_id                    
  public_subnet_id = module.network.public_subnet_ids[0]      

# Database module
module "database" {
  source             = "./modules/database"
  vpc_id             = module.network.vpc_id                
  private_subnet_ids = module.network.private_subnet_ids     
  rds_sg_id          = module.compute.ec2_security_group_id
}

