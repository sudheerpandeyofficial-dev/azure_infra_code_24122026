☁️ Azure Infrastructure Automation using Terraform

A modular Infrastructure as Code (IaC) project to provision Azure infrastructure using Terraform.

This repository contains reusable Terraform modules to create and manage Azure resources. The project follows a modular approach, making infrastructure easier to understand, maintain, reuse, and scale.

📌 Project Overview

The main objective of this project is to automate Azure infrastructure provisioning using Terraform.

Instead of creating Azure resources manually through the Azure Portal, Terraform is used to define infrastructure in configuration files (.tf).

🎯 What This Project Covers
Terraform Infrastructure as Code (IaC).
Azure Resource Group creation.
Azure Virtual Network (VNet).
Azure Subnet configuration.
Azure Public IP creation.
Azure Network Interface (NIC).
Azure Linux Virtual Machine deployment.
Terraform input variables and outputs.
Reusable modules using for_each.
Azure Storage Account remote state management.
Git and GitHub version control.
🏗️ Architecture Overview

The project follows this infrastructure flow:

text
              Azure Cloud
                   |
                   |
             Resource Group
                   |
                   |
             Virtual Network
                   |
                   |
                 Subnet
                   |
                   |
             Public IP Module
                   |
                   |
           Network Interface
                   |
                   |
             Linux VM Module
                   |
                   |
             Ubuntu Linux VM

Resource Explanation
Resource	Purpose
Resource Group	Organizes Azure resources
Virtual Network	Provides private network connectivity
Subnet	Divides the virtual network
Public IP	Provides public network addressing
NIC	Connects VM to the subnet
Linux VM	Hosts the Ubuntu operating system
Remote Backend	Stores Terraform state in Azure Storage
📂 Project Structure
text
azure_infra_code_24122026/
│
├── enviroments/
│   │
│   └── dev/
│       ├── main.tf
│       ├── variables.tf
│       ├── terraform.tfvars
│       └── backend.tf
│
├── modules/
│   │
│   ├── resource_group/
│   │
│   ├── virtual_network/
│   │
│   ├── subnet/
│   │
│   ├── azurerm_public_ip/
│   │
│   └── azurerm_linux_machin/
│
├── .gitignore
│
└── README.md


Note: The folder names above describe the intended organization. Adjust individual names and files to match the actual repository contents.

📁 Folder Description

1. enviroments/

Contains environment-specific Terraform configurations.

dev/ – Development environment configuration.
main.tf – Calls reusable Terraform modules.
variables.tf – Declares input variables.
terraform.tfvars – Provides environment-specific values.
backend.tf – Configures remote state storage.

2. modules/

Contains reusable Terraform modules.

Resource Group module.
Virtual Network module.
Subnet module.
Public IP module.
Linux Virtual Machine module.

Each module has its own responsibility, making the project modular and reusable.

⚙️ Prerequisites

Before running this project, make sure the following tools are installed:

Tool	Purpose
Terraform	Infrastructure provisioning
Azure CLI	Azure authentication
Git	Version control
GitHub Account	Source code hosting
Azure Subscription	Hosting infrastructure
Required Links
Terraform Installation
Azure CLI Installation
Azure Portal
Git Installation
🚀 Getting Started
Step 1: Clone the Repository
bash
git clone https://github.com/sudheerpandeyofficial-dev/azure_infra_code_24122026.git

Step 2: Navigate to Project Directory
bash
cd azure_infra_code_24122026

Step 3: Login to Azure
bash
az login


This command authenticates your Azure account.

To check the active subscription:

bash
az account show


If required, select your subscription:

bash
az account set --subscription "YOUR_SUBSCRIPTION_ID"

Step 4: Configure Terraform Variables

Navigate to the development environment:

bash
cd enviroments/dev


Create your terraform.tfvars file using the example configuration.

Example:

hcl
vm = {
  vm1 = {
    vm_name        = "dev-linux-vm"
    rg_name        = "dev-rg"
    location       = "Central India"
    vm_size        = "Standard_B1s"
    admin_username = "adminuser"
    admin_password = "CHANGE_ME"
    nic_name       = "dev-nic"
    subnet_name    = "dev-subnet"
    vnet_name      = "dev-vnet"
  }
}


Important: This is an illustrative example. Update the fields according to your actual variable definitions and module configuration.

Never commit real passwords, private keys, or sensitive credentials to GitHub.

Step 5: Initialize Terraform
bash
terraform init


Initializes Terraform and downloads the required providers and modules.

If using an Azure Storage remote backend, the Storage Account, Resource Group, and state container must already exist.

Step 6: Format Terraform Files
bash
terraform fmt -recursive


Formats Terraform configuration files.

Step 7: Validate Configuration
bash
terraform validate


Checks Terraform configuration syntax and internal consistency.

Step 8: Review Execution Plan
bash
terraform plan


Shows what Terraform intends to create, modify, or destroy.

Step 9: Deploy Azure Infrastructure
bash
terraform apply


Review the execution plan and confirm with yes when ready.

🧹 Destroy Infrastructure

To remove resources managed by this Terraform configuration:

bash
terraform destroy


Terraform displays a destruction plan and asks for confirmation.

To skip interactive confirmation:

bash
terraform destroy -auto-approve


Warning: This can permanently delete your managed Azure resources. Review the plan before proceeding.

🔄 Terraform Workflow

The general Terraform workflow used in this project:

text
Write Terraform Configuration
           |
           v
      terraform init
           |
           v
       terraform fmt
           |
           v
      terraform validate
           |
           v
       terraform plan
           |
           v
       terraform apply
           |
           v
    Azure Resources Created

🔐 Security Best Practices
Never upload terraform.tfvars containing secrets.
Never commit Terraform state files.
Use .gitignore to exclude sensitive files.
Prefer SSH key authentication for Linux VMs.
Mark sensitive Terraform variables as sensitive = true.
Use Azure Storage with appropriate access controls for remote state.
Store credentials securely using environment variables or a secrets manager.
Avoid exposing Azure subscription credentials in source code.
🧠 Key Terraform Concepts Practiced
Concept	Learning
Modules	Reusable infrastructure components
Variables	Dynamic configuration
Outputs	Sharing resource information
Data Sources	Retrieving existing Azure resources
for_each	Creating multiple resources
Resource References	Connecting Azure resources
Remote Backend	Centralized state management
Dependency Management	Resource creation order
📚 Learning Objectives

Through this project, the following practical skills are developed:

Understanding Terraform fundamentals.
Creating Azure resources using Terraform.
Designing reusable Terraform modules.
Passing variables between modules.
Using outputs to share resource IDs.
Managing multiple resources using for_each.
Connecting Azure networking resources.
Deploying Linux virtual machines.
Managing Terraform state.
Using Git and GitHub for version control.
👨‍💻 Author

Sudheer Pandey

GitHub: @sudheerpandeyofficial-dev

Project Repository: Azure Infrastructure Code

⭐ Support

If you find this project useful for learning Terraform and Azure Infrastructure as Code, feel free to star the repository.

Happy Learning & Happy Automating! 🚀
