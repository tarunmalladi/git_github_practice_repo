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

The plan workflow runs format and Terraform validation first, then plans pull
requests targeting `main` and non-`main` branch pushes. Apply runs when code is
pushed to `main`. The plan and apply jobs use separate `terraform-plan` and
`production` GitHub environments; configure required reviewers on `production`
if manual approval is needed. GitHub does not expose repository secrets to
forked PR workflows, so use an in-repository branch when the plan must run.

Configure these shared repository secrets:

| Secret | Value |
| --- | --- |
| `AZURE_TENANT_ID` | Entra tenant ID |
| `AZURE_SUBSCRIPTION_ID` | Target subscription ID |

Configure these environment secrets on `terraform-plan`:

| Secret | Value |
| --- | --- |
| `AZURE_PLAN_CLIENT_ID` | Read-only plan service principal client ID |
| `AZURE_PLAN_CLIENT_SECRET` | Plan service principal client secret |

Configure these environment secrets on `production`:

| Secret | Value |
| --- | --- |
| `AZURE_APPLY_CLIENT_ID` | Apply service principal client ID |
| `AZURE_APPLY_CLIENT_SECRET` | Apply service principal client secret |

The `backend.conf` file must be present in the repository root for the
workflows. Grant the plan service principal read access to the Azure resources
and `Storage Blob Data Contributor` on the backend storage account. Grant the
apply service principal the permissions required to manage the resources and
the same backend storage role. In branch protection for `main`, require the
`Terraform validation` and `Plan Azure infrastructure` checks.

You can override defaults with `terraform.tfvars`, for example:

```hcl
subscription_id = "<subscription-id>"
tenant_id       = "<tenant-id>"
location        = "Central India"
```
