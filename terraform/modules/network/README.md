# Network module

Creates the base networking required by EKS and RDS:
- VPC
- two public subnets
- two private subnets
- Internet Gateway
- NAT Gateway
- public/private route tables

The EKS worker nodes and RDS database use private subnets. Public subnets are reserved for internet-facing load balancers.
