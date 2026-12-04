# AWS Infrastructure Provisioning Using Terraform Modules

## Project Overview

This project demonstrates the automated provisioning of AWS cloud infrastructure using **Terraform (Infrastructure as Code)**.

The main objective is to create, configure, and manage AWS resources using reusable Terraform modules instead of manually creating resources through the AWS Management Console.

The project provisions an AWS environment consisting of a Virtual Private Cloud (VPC), public and private subnets, an EC2 instance, an S3 bucket, an RDS MySQL database, and IAM permissions.

It also implements remote Terraform state management using an Amazon S3 backend.

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Implement a modular Terraform architecture for better code organization and reusability.
- Create a custom VPC with public and private subnet configurations.
- Deploy an EC2 instance inside a public subnet.
- Create an Amazon S3 bucket for cloud storage.
- Provision an Amazon RDS database inside private subnets.
- Configure IAM roles and permissions to allow EC2 to access S3 securely.
- Configure security groups to control communication between AWS resources.
- Implement remote Terraform state storage using an S3 backend.
- Understand how to manage AWS infrastructure through Infrastructure as Code (IaC).

## Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS VPC | Network isolation |
| AWS EC2 | Compute resources |
| AWS S3 | Object storage and remote state |
| AWS RDS | Managed database |
| AWS IAM | Identity and access management |
| AWS Security Groups | Network traffic control |
| AWS CLI | AWS resource management |
| Git & GitHub | Version control |

## AWS Services Implemented

### 1. Amazon VPC
- Created a custom Virtual Private Cloud.
- Configured public and private subnets.
- Created the networking foundation for AWS resources.
- Exported VPC and subnet IDs for use by other Terraform modules.

### 2. Amazon EC2
- Provisioned an EC2 instance in the public subnet.
- Configured the AMI, instance type, key pair, and instance name using variables.
- Configured a security group for instance access.
- Associated an IAM instance profile with the EC2 instance.

### 3. Amazon S3
- Created an S3 bucket using Terraform.
- Configured bucket-related outputs.
- Created IAM permissions to allow the EC2 instance to access the S3 bucket.

### 4. Amazon RDS
- Provisioned an Amazon RDS database.
- Configured the database engine, instance class, storage, username, and password.
- Used private subnet IDs for database networking.
- Configured database security group access from the EC2 security group.

### 5. IAM
- Created an IAM role for EC2.
- Configured an EC2 trust relationship.
- Created permissions for accessing the S3 bucket.
- Associated the IAM instance profile with EC2.

### 6. Terraform Remote Backend
- Configured Amazon S3 as the Terraform remote backend.
- Stored the Terraform state file in an S3 bucket.
- Enabled state encryption.
- Enabled S3 lockfile-based state locking.

## Project Architecture

The infrastructure follows a modular architecture in which each AWS service is managed through an independent Terraform module.

```text
                    Terraform
                        |
                  Root Configuration
                        |
          +-------------+-------------+
          |             |             |
        VPC            S3            EC2
          |             |             |
    +-----+-----+       |       Public Subnet
    |           |       |             |
  Public     Private    |        EC2 Instance
  Subnets    Subnets    |             |
    |           |       |        IAM Role
    |           |       |             |
    |           +-------|-------------+
    |                   |
    |               S3 Bucket
    |
    +-------------------------+
                              |
                         RDS MySQL
                      Private Subnets

       Terraform State -> S3 Remote Backend
```

## Project Directory Structure

```text
Terraform_Module/
│
├── modules/
│   │
│   ├── VPC/
│   │   ├── main.tf
│   │   ├── variable.tf
│   │   └── output.tf
│   │
│   ├── EC2/
│   │   ├── main.tf
│   │   ├── variable.tf
│   │   └── output.tf
│   │
│   ├── S3/
│   │   ├── main.tf
│   │   ├── variable.tf
│   │   └── output.tf
│   │
│   └── RDS/
│       ├── main.tf
│       ├── variable.tf
│       └── output.tf
│
├── main.tf
├── provider.tf
├── variable.tf
├── backend.tf
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

## Tasks Performed

The following tasks were completed during the project:

- Designed a modular Terraform project structure.
- Configured the AWS provider and region.
- Created reusable Terraform modules for VPC, EC2, S3, and RDS.
- Established dependencies between modules using input variables and outputs.
- Created public and private subnet configurations.
- Provisioned an EC2 instance in the public subnet.
- Created an S3 bucket and configured IAM access permissions.
- Provisioned an RDS database using private subnet IDs.
- Configured security groups for controlled communication.
- Implemented remote state storage using an S3 backend.
- Used Terraform variables to make infrastructure configurations reusable.
- Used Git and GitHub for source code management.

## Implementation Steps

### Step 1: Install and Configure Terraform

Install Terraform and AWS CLI on your system.

Verify the installation:

```bash
terraform --version
aws --version
```

Configure AWS credentials using:

```bash
aws configure
```

Provide your AWS Access Key ID, Secret Access Key, default region, and output format.

Use an IAM identity with the necessary permissions for the resources being provisioned.

### Step 2: Clone the Repository

Clone the project from GitHub:

```bash
git clone https://github.com/arjunsanthosh594/Terraform_Module.git
```

Navigate to the project directory:

```bash
cd Terraform_Module
```

### Step 3: Configure Terraform Variables

Configure the required variables in your local `terraform.tfvars` file.

Example:

```hcl
region              = "ap-south-1"
aws_ami             = "YOUR_AMI_ID"
instance_type       = "t2.micro"
instance_name       = "Terraform-EC2"
key_name            = "YOUR_KEY_PAIR"
environment         = "dev"

bucket              = "YOUR_UNIQUE_S3_BUCKET_NAME"

engine              = "mysql"
instance_class      = "db.t3.micro"
db_username         = "admin"
db_password         = "YOUR_SECURE_PASSWORD"

allocated_storage   = 20
skip_final_snapshot = true
```

**Important:** The above values are examples. Use values supported by your AWS region and account. Keep `terraform.tfvars` private and never commit database passwords or AWS credentials to GitHub.

### Step 4: Configure the S3 Backend

Configure the S3 backend in `backend.tf` to store Terraform state remotely.

The backend configuration includes:

- S3 bucket name.
- State file key.
- AWS region.
- State encryption.
- State locking using an S3 lockfile.

The backend bucket must exist before Terraform initializes the backend.

### Step 5: Initialize Terraform

Initialize the Terraform working directory and download the required provider plugins.

```bash
terraform init
```

### Step 6: Validate Terraform Configuration

Check the configuration for syntax and structural errors.

```bash
terraform validate
```

### Step 7: Format Terraform Files

Format the Terraform configuration files.

```bash
terraform fmt -recursive
```

### Step 8: Review the Execution Plan

Generate an execution plan to review the AWS resources Terraform intends to create.

```bash
terraform plan
```

Check the planned changes before proceeding.

### Step 9: Provision AWS Infrastructure

Apply the Terraform configuration to create the AWS resources.

```bash
terraform apply
```

Review the execution plan and confirm by entering:

```text
yes
```

Terraform will provision the infrastructure based on the root configuration and its modules.

### Step 10: Verify AWS Resources

After successful provisioning, verify the created resources in the AWS Management Console.

Check:

- VPC and subnet configurations.
- EC2 instance status.
- S3 bucket creation.
- RDS database status.
- IAM role and instance profile.
- Security group configurations.
- Terraform remote state file in S3.

### Step 11: Destroy Infrastructure

After completing testing, destroy the resources if they are no longer required.

```bash
terraform destroy
```

Review the destruction plan carefully before confirming.

**Note:** Destroying the infrastructure can permanently delete resources and data. Ensure that important database data and other resources are backed up before proceeding.

## Terraform Commands Reference

| Command | Description |
|---|---|
| `terraform init` | Initializes Terraform |
| `terraform fmt -recursive` | Formats Terraform files |
| `terraform validate` | Validates configuration |
| `terraform plan` | Previews infrastructure changes |
| `terraform apply` | Creates or updates infrastructure |
| `terraform show` | Displays the current state |
| `terraform state list` | Lists managed resources |
| `terraform output` | Displays Terraform outputs |
| `terraform destroy` | Destroys managed infrastructure |

## Security Best Practices

- Never upload AWS access keys or secret keys to GitHub.
- Do not commit `terraform.tfvars` containing sensitive information.
- Keep database passwords confidential.
- Use IAM roles instead of hardcoding AWS credentials in EC2 instances.
- Restrict security group access to trusted sources.
- Keep the RDS database in private subnets.
- Enable encryption for remote Terraform state storage.
- Use appropriate IAM permissions following the principle of least privilege.
- Back up important infrastructure state and database information.

## Learning Outcomes

Through this project, I gained practical experience in:

- Infrastructure as Code using Terraform.
- Creating and managing reusable Terraform modules.
- AWS networking using VPC and subnets.
- EC2 provisioning and configuration.
- S3 storage and IAM integration.
- RDS database provisioning.
- AWS security groups and IAM roles.
- Terraform variables, outputs, and module dependencies.
- Remote state management using an S3 backend.
- Managing infrastructure changes using Terraform commands.

## Future Improvements

- Implement Terraform workspaces for multiple environments.
- Add automated Terraform deployment using GitHub Actions.
- Introduce reusable modules for additional AWS services.
- Implement enhanced monitoring and logging.
- Add automated infrastructure validation and security scanning.

## Author

**Arjun Santhosh**

GitHub: [@arjunsanthosh594](https://github.com/arjunsanthosh594)

Project Repository: [Terraform_Module](https://github.com/arjunsanthosh594/Terraform_Module)

---

⭐ If you find this project useful, consider giving the repository a star!

**Disclaimer:** This project is developed for learning and practical implementation of AWS Infrastructure as Code using Terraform. AWS resources may incur charges. Review your AWS resources and billing before and after deployment.
