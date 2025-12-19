module "vpc" {
    # source = "../terraform-aws-vpc"
    source = "git::https://github.com/charithab/terraform-aws-vpc.git?ref=main"
    project = var.project
    environment = var.environment

    public_subnet_cidrs = var.public_subnet_cidr
    private_subnet_cidrs = var.private_subnet_cidr
    database_subnet_cidrs = var.database_subnet_cidr
    is_peering_required = true
}