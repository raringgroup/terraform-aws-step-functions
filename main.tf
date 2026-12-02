## ----------------------------------------------------------------------------
## Copyright 2026 Raring Group LLC
## Copyright 2017-2023 Cloud Posse, LLC
##
## Licensed under the Apache License, Version 2.0 (the "License");
## you may not use this file except in compliance with the License.
## You may obtain a copy of the License at
##
##     http://www.apache.org/licenses/LICENSE-2.0
##
## Unless required by applicable law or agreed to in writing, software
## distributed under the License is distributed on an "AS IS" BASIS,
## WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
## See the License for the specific language governing permissions and
## limitations under the License.
##
## Modified from upstream terraform-aws-step-functions (https://github.com/cloudposse/terraform-aws-step-functions) by Raring Group LLC.
## ----------------------------------------------------------------------------

locals {
  step_function_name = var.step_function_name != null && var.step_function_name != "" ? var.step_function_name : module.context.id
}

## ------------------------------------------------------------------------------
## Step function
## ------------------------------------------------------------------------------
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/sfn_state_machine
resource "aws_sfn_state_machine" "default" {
  count = module.context.enabled ? 1 : 0

  name       = local.step_function_name
  type       = upper(var.type)
  role_arn   = module.iam_role.arn
  definition = jsonencode(var.definition)

  dynamic "logging_configuration" {
    for_each = local.logging_enabled ? [true] : []

    content {
      log_destination        = lookup(var.logging_configuration, "log_destination", null) != null ? lookup(var.logging_configuration, "log_destination") : "${local.cloudwatch_log_group_arn}:*"
      include_execution_data = lookup(var.logging_configuration, "include_execution_data", null)
      level                  = lookup(var.logging_configuration, "level", null)
    }
  }

  dynamic "tracing_configuration" {
    for_each = module.context.enabled && var.tracing_enabled ? [true] : []
    content {
      enabled = true
    }
  }

  tags = module.context.tags
}
