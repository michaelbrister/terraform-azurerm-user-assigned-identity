# Azure User Assigned Identity

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "user_assigned_identity" {
  source              = "../terraform-azurerm-user-assigned-identity"
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders-dev-eus-01"
  location            = "eastus"
}
```

See the [basic example](examples/basic) and [complete example](examples/complete) for full configurations.

## Terratest

Run `make test` for offline input checks. Run `make test-integration` for the Go suite, including mocked Terraform plans and validation of both examples. The tests use temporary directories and do not provision Azure resources.

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_user_assigned_identity.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/user_assigned_identity) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Location for the user assigned identity. | `string` | n/a | yes |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Optional explicit name using the id CAF prefix. Azure length and character limits still apply. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group name for the user assigned identity. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of resource tags to apply to the resources. Overrides default tags on matching keys. | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (id-<workload>-<environment>[-<location\_short>][-<instance>]). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_client_id"></a> [client\_id](#output\_client\_id) | Client id for workload sign-in. |
| <a name="output_id"></a> [id](#output\_id) | Id of the user assigned identity. |
| <a name="output_name"></a> [name](#output\_name) | Name of the user assigned identity. |
| <a name="output_principal_id"></a> [principal\_id](#output\_principal\_id) | Principal id of the user assigned identity. |
| <a name="output_tenant_id"></a> [tenant\_id](#output\_tenant\_id) | Tenant id for workload sign-in. |
<!-- END_TF_DOCS -->