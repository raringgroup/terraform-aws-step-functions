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
  logging_enabled                 = module.context.enabled && try(var.logging_configuration["level"], null) != null && try(var.logging_configuration["level"], "OFF") != "OFF"
  create_aws_cloudwatch_log_group = module.context.enabled && (var.existing_aws_cloudwatch_log_group_arn == null || var.existing_aws_cloudwatch_log_group_arn == "")
  cloudwatch_log_group_arn        = local.create_aws_cloudwatch_log_group ? one(aws_cloudwatch_log_group.logs[*].arn) : var.existing_aws_cloudwatch_log_group_arn
  cloudwatch_log_name             = var.cloudwatch_log_group_name != null && var.cloudwatch_log_group_name != "" ? var.cloudwatch_log_group_name : module.logs_label.id
}

# ------------------------------------------------------------------------------
# Cloudwatch Logs Context
# ------------------------------------------------------------------------------
module "logs_label" {
  # Modified from upstream: uses the Raring Group context module instead of the upstream registry module.
  source = "git::https://github.com/raringgroup/terraform-null-context.git?ref=v0.1.0"

  attributes = ["logs"]

  context = module.context.self
  enabled = module.context.enabled && local.logging_enabled
}


# ------------------------------------------------------------------------------
# Cloudwatch Logs
# ------------------------------------------------------------------------------
data "aws_iam_policy_document" "logs" {
  count = module.logs_label.enabled ? 1 : 0

  statement {
    effect = "Allow"

    actions = [
      "logs:CreateLogDelivery",
      "logs:GetLogDelivery",
      "logs:UpdateLogDelivery",
      "logs:DeleteLogDelivery",
      "logs:ListLogDeliveries",
      "logs:PutResourcePolicy",
      "logs:DescribeResourcePolicies",
      "logs:DescribeLogGroups"
    ]

    resources = ["*"]
  }
}

resource "aws_cloudwatch_log_group" "logs" {
  count = local.create_aws_cloudwatch_log_group && local.logging_enabled ? 1 : 0

  name              = local.cloudwatch_log_name
  retention_in_days = var.cloudwatch_log_group_retention_in_days
  kms_key_id        = var.cloudwatch_logs_kms_key_arn

  tags = module.logs_label.tags
}
