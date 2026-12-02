# terraform-aws-step-functions

Terraform module to provision [AWS Step Functions](https://docs.aws.amazon.com/step-functions/latest/dg/welcome.html), with logging and an IAM role.

Part of the [Raring Group](https://github.com/raringgroup) Terraform module library.

## Usage

```hcl
module "step_function" {
  source = "git::https://github.com/raringgroup/terraform-aws-step-functions.git?ref=v0.1.0"

  context = module.context.self

  type       = "STANDARD"
  definition = local.definition
}
```

Naming and tagging come from [`terraform-null-context`](https://github.com/raringgroup/terraform-null-context). Add `_context.tf` to the calling configuration and pass `context = module.context.self`. The context inputs (`enabled`, `namespace`, `environment`, `label_order`, ...) can also be set directly on the module block; they override the passed context.

## Requirements

| Name | Version |
|------|---------|
| terraform | `>= 1.3.0` |
| aws | `>= 4.0` |

## Examples

Each example is self-contained and calls the module with `source = "../../"`.

| Example | Scenario |
|---------|----------|
| [`complete`](examples/complete) | Complete configuration that exercises the module. |

## Inputs and outputs

See the variable and output files in this repository for all inputs and outputs.

## Versioning

Releases follow semantic versioning and are tagged `vX.Y.Z`. Pin `?ref=` to a tag.

## Contributing

Work happens on `develop` through feature branches and pull requests. See the Raring Group gitflow standards.

## License

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).

Derived from [cloudposse/terraform-aws-step-functions](https://github.com/cloudposse/terraform-aws-step-functions), Copyright 2017-2023 Cloud Posse, LLC, under Apache-2.0. `_context.tf` is derived from [cloudposse/terraform-null-label](https://github.com/cloudposse/terraform-null-label), Copyright 2017-2020 Cloud Posse, LLC, under Apache-2.0.
