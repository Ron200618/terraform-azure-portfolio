# Terraform Azure Infrastructure Lab

[![Terraform CI](https://github.com/Ron200618/terraform-azure-portfolio/actions/workflows/terraform.yml/badge.svg)](https://github.com/Ron200618/terraform-azure-portfolio/actions/workflows/terraform.yml)

## Project Overview

This is a hands-on learning project focused on developing practical Terraform, Infrastructure as Code (IaC), Azure cloud infrastructure, and DevOps skills.

The project demonstrates the provisioning and management of modular Azure infrastructure using Terraform, secure remote state management, and automated infrastructure validation and planning through GitHub Actions.

## Key Features

- Infrastructure provisioning using Terraform
- Modular and reusable network configuration
- Azure Linux virtual machine deployment
- Network security groups and restricted SSH access
- SSH key-based authentication
- Remote state management using Azure Blob Storage
- State locking and blob versioning
- Terraform state migration and resource imports
- Automated CI pipeline using GitHub Actions
- Passwordless Azure authentication using OIDC
- Role-Based Access Control (RBAC)

## Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| Microsoft Azure | Cloud infrastructure |
| Azure Blob Storage | Remote state management |
| Microsoft Entra ID | Identity and access management |
| GitHub Actions | Automated validation and planning |
| Git & GitHub | Version control |
| Azure CLI | Cloud resource management |
| Ubuntu & WSL | Development environment |
| HCL & YAML | Infrastructure and workflow configuration |

## Architecture
```mermaid
flowchart TD
    A[Local WSL Environment] -->|Git Push| B[GitHub Repository]
    B --> C[GitHub Actions]
    C -->|OIDC| D[Azure Managed Identity]
    D -->|Reader| E[Azure Infrastructure]
    D -->|Blob Data Contributor| F[Azure Blob Storage]
    F --> G[Remote Terraform State]
    E --> H[Virtual Network]
    H --> I[Subnet]
    J[Network Security Group] --- I
    I --> K[Network Interface]
    L[Public IP] --- K
    K --> M[Ubuntu Virtual Machine]
    M --> N[OS Disk]
```

### Azure Resource Visualization

![Azure Resource Visualization](docs/screenshots/resource-visualizer.png)

## Project Structure

```text
terraform-azure-portfolio/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── docs/
│   └── screenshots/
├── modules/
│   └── network/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── backend.tf
├── compute.tf
├── locals.tf
├── main.tf
├── moved.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

| File | Purpose |
|---|---|
| main.tf | Root module and resource group |
| compute.tf | Virtual machine configuration |
| backend.tf | Azure remote state configuration |
| providers.tf | AzureRM provider configuration |
| variables.tf | Input variable declarations |
| locals.tf | Resource naming conventions |
| outputs.tf | Infrastructure outputs |
| moved.tf | Resource state migration |
| modules/network/ | Reusable networking module |
| .github/workflows/ | Automated Terraform CI pipeline |
| docs/screenshots/ | Project documentation and screenshots |

## Security and Authentication

The project implements several cloud security practices
to protect infrastructure, access credentials and Terraform state.

### Network Security

- Network Security Group (NSG) associated with the subnet.
- Inbound SSH access restricted to a specific source IP (/32).
- SSH public key authentication.
- Password authentication disabled.

### Identity and Access Management

- User Assigned Managed Identity for GitHub Actions.
- OpenID Connect (OIDC) authentication.
- Short-lived authentication tokens instead of client secrets.
- Federated credentials restricted to the main branch.
- Least privilege access using Azure RBAC.

### RBAC Permissions

| Role | Scope | Purpose |
|---|---|---|
| Reader | Infrastructure Resource Group | Read infrastructure for Terraform plan |
| Storage Blob Data Contributor | State container | Remote state access and locking |

### Sensitive Data Protection

- Terraform state files excluded from Git.
- Local variable files excluded using .gitignore.
- SSH private keys stored outside the repository.
- Environment-specific values managed through GitHub Secrets.

![Network Security Group](docs/screenshots/network-security-group.png)

## Remote State Management

Terraform state is stored remotely in Azure Blob Storage
instead of relying on local state files.

### Backend Configuration

- Azure Storage Account (Standard_LRS).
- Dedicated resource group for state management.
- Microsoft Entra ID authentication.
- Shared Key authentication disabled.
- Anonymous public blob access disabled.
- Minimum TLS version 1.2.
- Encryption at rest and in transit.
- Blob versioning enabled.

### State Locking

Azure Blob Lease provides automatic state locking
to prevent concurrent Terraform operations from
modifying the same state.

State locking was successfully tested using two
simultaneous Terraform sessions.

### State Migration

Existing infrastructure was migrated from the local
backend to Azure Blob Storage without recreating
or modifying Azure resources.

![Terraform Plan](docs/screenshots/terraform-plan.png)

## CI/CD Pipeline

The project uses GitHub Actions to automate Terraform
configuration validation and infrastructure planning.

### Pipeline Stages

| Stage | Description |
|---|---|
| Checkout | Downloads repository files |
| Setup Terraform | Installs Terraform |
| Format Check | Checks HCL formatting |
| Init | Initializes providers and modules |
| Validate | Validates Terraform configuration |
| Azure Login | Authenticates using OIDC |
| Backend Init | Connects to Azure remote state |
| Plan | Previews infrastructure changes |

### Workflow Behavior

- Automatically triggered on pushes and pull requests
  targeting the main branch.
- Formatting and validation run without Azure credentials.
- Azure authentication and infrastructure planning
  run only on pushes to the main branch.
- No permanent Azure client secrets are required.
- Terraform apply is performed manually to prevent
  unintended infrastructure changes.

### Successful Pipeline Execution

All eight pipeline stages were successfully completed
in 38 seconds.

![GitHub Actions Pipeline](docs/screenshots/github-actions.png)

## Deployment Instructions

### Prerequisites

- Terraform installed
- Azure CLI installed
- Active Azure subscription
- Git installed
- SSH key pair
- Azure Storage Account and Blob Container for remote state

### 1. Clone the Repository

```bash
git clone https://github.com/Ron200618/terraform-azure-portfolio.git
cd terraform-azure-portfolio
```

### 2. Authenticate with Azure

```bash
az login
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
```

### 3. Configure the Environment

Copy the example configuration files:

```bash
cp backend.hcl.example backend.hcl
cp terraform.tfvars.example terraform.tfvars
```

Update backend.hcl with your own Azure Storage Account,
Resource Group and Blob Container details.

Update terraform.tfvars with your VM size, allowed SSH
source IP and SSH public key.
### 4. Initialize and Validate Terraform

```bash
terraform init -reconfigure -backend-config=backend.hcl
terraform fmt -recursive
terraform validate
```

### 5. Preview and Deploy Infrastructure

```bash
terraform plan
terraform apply
```

Review the execution plan before approving deployment.

### 6. Connect to the Virtual Machine

```bash
ssh -i ~/.ssh/terraform_lab azureuser@$(terraform output -raw public_ip)
```

### 7. Clean Up Resources

To remove the lab infrastructure and avoid unnecessary costs:

```bash
terraform destroy
```

Review the destruction plan before approving.
The separately provisioned remote state storage and
managed identity are not removed by this command.

## Screenshots

### Azure Resource Group

Overview of the Azure resources provisioned
and managed using Terraform.

![Azure Resource Group](docs/screenshots/resource-group.png)

### Virtual Network and Subnet

Azure virtual network with a dedicated subnet
and an associated Network Security Group.

![Virtual Network](docs/screenshots/virtual-network.png)

## Challenges and Lessons Learned

This project provided hands-on experience with real-world
Terraform and Azure infrastructure challenges.

### Challenges

- Understanding Terraform resource references and module outputs.
- Refactoring infrastructure into reusable modules.
- Migrating Terraform state without recreating resources.
- Troubleshooting Azure RBAC permission errors.
- Resolving environment-specific GitHub Actions failures.
- Troubleshooting OIDC federated identity configuration.

### Lessons Learned

- Always review Terraform plans before applying changes.
- Use variables and modules to improve code reusability.
- Store Terraform state securely in a remote backend.
- Use state locking to prevent concurrent modifications.
- Follow the principle of least privilege.
- Prefer OIDC authentication over permanent credentials.
- Avoid dependencies on local file paths in CI pipelines.
- Use Git for infrastructure version control.

### Future Improvements

- Create a reusable compute module.
- Support multiple deployment environments.
- Implement automated security scanning.
- Add infrastructure deployment with manual approval.
- Improve monitoring and logging.

### Project Status

The Azure infrastructure was successfully deployed,
tested and subsequently decommissioned to avoid
unnecessary cloud costs.

The repository is maintained as a portfolio project.
The current CI pipeline performs Terraform formatting
and validation checks without requiring Azure credentials.

The original OIDC authentication, remote state management
and automated Terraform planning were successfully tested
and are documented in this repository.
