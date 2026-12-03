# git_github_practice_repo

This repository creates an Azure resource group, virtual network, subnet,
network security group, storage account, and Key Vault with Terraform. The
network security group is associated with the subnet and uses Azure's default
security rules.

## Defaults

| Setting | Default |
| --- | --- |
| Subscription ID | Azure CLI/`ARM_SUBSCRIPTION_ID` |
| Tenant ID | Azure CLI/`ARM_TENANT_ID` |
| Location | East US |
| Resource group | `git-github-rg` |
| Virtual network | `git-github-vnet` |
| Address space | `10.0.0.0/16` |
| Subnet | `git-github-snet` |
| Subnet prefix | `10.0.1.0/24` |
| Storage account | Generated unique name |
| Key Vault | Generated unique name |

For local deployment, authenticate with Azure, then initialize the remote
backend using the root `backend.conf` file:

```powershell
az login
az account set --subscription "<subscription-id>"
terraform init -backend-config=backend.conf
terraform plan
terraform apply
```

Terraform uses an Azure Storage remote backend. Create the backend storage
account and blob container before running Terraform. Provide `backend.conf`
with the storage account resource group, account name, container, state key,
and `use_azuread_auth = true`. Keep credentials out of this file; the service
principal authenticates to Azure Storage using its Entra identity and needs
`Storage Blob Data Contributor` on the state storage account.

Example `backend.conf`:

```hcl
resource_group_name  = "state-resource-group"
storage_account_name = "stateaccount"
container_name       = "tfstate"
key                  = "git-github-practice.tfstate"
use_azuread_auth     = true
```

## GitHub Actions

The workflows in `.github/workflows` run a plan for non-`main` branch pushes
and apply changes when code is pushed to `main`. The plan job uses the
`terraform-plan` GitHub environment, while apply uses `production`; configure
required reviewers on `production` if manual approval is needed. Both workflows
authenticate with the Azure service principal client secret.

Configure these repository secrets:

| Secret | Value |
| --- | --- |
| `AZURE_CLIENT_ID` | Entra service principal client ID |
| `AZURE_CLIENT_SECRET` | Entra service principal client secret |
| `AZURE_TENANT_ID` | Entra tenant ID |
| `AZURE_SUBSCRIPTION_ID` | Target subscription ID |

The `backend.conf` file must be present in the repository root for the
workflows. Grant the service principal permissions to manage the Terraform
resources and `Storage Blob Data Contributor` on the backend storage account.
Protect the `production` GitHub environment with required reviewers if apply
should wait for approval.

You can override defaults with `terraform.tfvars`, for example:

```hcl
subscription_id = "<subscription-id>"
tenant_id       = "<tenant-id>"
location        = "Central India"
```
