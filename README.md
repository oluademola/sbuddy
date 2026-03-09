# AWS VPC with Public and Private EC2 Instances

## Overview

This project deploys an AWS environment using Terraform consisting of:

- A VPC with one public subnet and one private subnet
- Two Linux based EC2 instances (one in each subnet)
- Restricted access controls between instances
- Internet access for both instances (direct and through NAT)

The infrastructure can be provisioned and destroyed using standard Terraform workflow.

## Architecture

- The public EC2 instance is deployed in the public subnet and is accessible only from a single trusted IP address over SSH.
- The private EC2 instance is deployed in the private subnet and is accessible only from the public EC2 instance over SSH.
- The public EC2 instance reaches the internet directly through an Internet Gateway.
- The private EC2 instance reaches the internet indirectly through a NAT Gateway.

## Design

- The solution is split into two modules:
  - `vpc`: VPC, subnets, routing, IGW, NAT Gateway
  - `ec2`: security groups and EC2 instances
- A **security group reference** is used to restrict access to the private EC2 instance from only the public EC2 instance. And the private instance has no public IP.
- Default AWS provider tags are configured for consistency and traceability.
- Amazon Linux AMIs are selected dynamically using a data source to avoid hardcoding AMI IDs.

## Prerequisites

- Terraform >= 1.3
- An already configured AWS credentials locally
- An existing SSH key pair locally as well

## Files

- `terraform.tf` - Terraform and provider version constraints
- `provider.tf` - AWS provider configuration and default tags
- `variables.tf` - input variables
- `main.tf` - root module
- `outputs.tf` - root outputs
- `terraform.tfvars.example` - configurable settings for the deployment
- `modules/vpc` - networking resources
- `modules/ec2` - instance and security group resources

## Usage

### 1. Clone the repository

```bash
git clone https://github.com/oluademola/sbuddy.git
cd sbuddy
```
### 2. Create tfvar file and copy the example variables file

```bash
cp terraform.tfvars.example terraform.tfvars

Edit the terraform.tfvars file with your values:

allowed_ingress_ip = "<your_public_ip>/32"
public_key_path    = "/Users/<yourusername>/.ssh/<id_rsa.pub>"
```

### 3. Provision the Infra with tf workflow


Initialize Terraform:
```bash
terraform init
```
Review plan:
```bash
terraform plan
```
Deploy infra to AWS:
```bash
terraform apply
```
## Validation

Tested with Terraform version >= 1.3 and AWS provider ~> 6.0. The environment was validated with the following checks:

1. SSH access to the public instance from the configured trusted IP.
2. Tested internet connectivity from the public instance verified with:
```bash
ping google.com
```
3. SSH access from the public instance to the private instance using SSH agent forwarding:
```bash
ssh -A -i ~/.ssh/<id_rsa> ec2-user@<public-ip> 

Then inthe public instance:

ssh ec2-user@<private-ip>
```
4. Tested internet connectivity from the private instance verified via NAT Gateway:
```bash
ping google.com
```

## Deprovision Resources
```bash
terraform destroy
```
