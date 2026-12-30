# AWS Web Server Infrastructure with Terraform

I built this project to practice deploying a highly available web application on AWS using Terraform. My aim was to understand how VPC networking, EC2 instances, security groups, an Application Load Balancer (ALB) and Route 53 work together, and how to manage these resources using reusable Terraform modules.

## Architecture

![AWS architecture diagram](diagram.JPG)

The application is designed to run across three Availability Zones in the `us-east-1` region. Each EC2 instance runs Apache on Amazon Linux 2023. The load balancer distributes incoming HTTP requests across healthy instances.

Each web server displays its own private and public IP addresses in a different color. This makes it easy to identify which instance is responding when testing the load balancer.

## AWS services used

| Service | Purpose |
| --- | --- |
| VPC | Isolated network with CIDR block `10.0.0.0/16` |
| Subnets | Three public subnets across different Availability Zones |
| Internet Gateway | Internet connectivity for public subnets |
| Route Tables | Routing traffic through the Internet Gateway |
| EC2 | Three Amazon Linux 2023 web servers running Apache |
| Security Groups | Separate security groups for the ALB and the EC2 instances |
| Application Load Balancer | Distributes HTTP requests across the web servers |
| Route 53 | Maps a custom subdomain to the ALB |
| S3 | Stores Terraform state remotely |

## Project structure

```text
.
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── .terraform.lock.hcl
└── modules/
    ├── vpc/
    ├── sg/
    ├── ec2/
    ├── alb/
    └── route53/
```

The root module connects the child modules using input variables and outputs. For example, the VPC module exports the subnet IDs, the EC2 module consumes those IDs, and the ALB module receives the EC2 instance IDs for its target group.

## Prerequisites

- Terraform and AWS CLI installed
- An AWS account with permissions to create the required resources
- An existing S3 bucket for Terraform state
- An existing public Route 53 hosted zone for your domain

Before deploying, update the backend bucket in `provider.tf`, the domain and record name in the Route 53 module, and the network configuration in `terraform.tfvars` as needed. Do not put AWS credentials into Terraform files.

## Deploy the infrastructure

Authenticate to the appropriate AWS account and run the following commands from the root directory:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Review the plan before approving the deployment.

## Testing the application

1. Check that the registered EC2 instances are healthy in the ALB target group.
2. Open the ALB DNS name or your custom Route 53 subdomain in a browser using HTTP.
3. Refresh the page several times to observe responses from the different web servers.
4. Check the displayed text color and IP addresses to identify the responding instance.

## Clean up

This is a learning environment, so I recommend removing the resources when testing is complete to avoid unnecessary AWS charges.

```bash
terraform plan -destroy
terraform destroy
```

If ALB deletion protection was enabled on a deployed load balancer, disable it on the existing resource before destroying the infrastructure. Keep the remote state bucket intact.

## What I learned

- Creating reusable Terraform modules and passing values between them
- Using data sources, `count`, list indexing and splat expressions
- Bootstrapping EC2 instances with user data and retrieving instance metadata using IMDSv2
- Restricting backend HTTP access to the load balancer's security group
- Configuring DNS and understanding how load balancing works across Availability Zones
- Managing infrastructure remotely using Terraform state

## Next steps

- Add a GitHub Actions workflow for formatting and validation
- Configure HTTPS using AWS Certificate Manager
- Move the EC2 instances into private subnets
- Explore launch templates and Auto Scaling Groups
- Enable S3 state locking and add monitoring and alerts

This project is part of my hands-on AWS and Terraform learning journey.

**Tabish Ahmed**  
AWS Certified Solutions Architect – Associate  
[GitHub](https://github.com/Tabishaws9169) | [LinkedIn](https://www.linkedin.com/in/tabish7777/)
