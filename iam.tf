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
  default_principals = {
    Service = [
      "states.${local.region}.amazonaws.com"
    ]
  }

  policy_documents = concat(
    var.policy_documents,
    module.logs_label.enabled ? [data.aws_iam_policy_document.logs[0].json] : []
  )
}


# ------------------------------------------------------------------------------
# Iam Role Context
# ------------------------------------------------------------------------------
module "iam_role_context" {
  # Modified from upstream: uses the Raring Group context module instead of the upstream registry module.
  source     = "git::https://github.com/raringgroup/terraform-null-context.git?ref=v0.1.0"
  context    = module.context.self
  attributes = ["role"]
}


# ------------------------------------------------------------------------------
# Iam Role
# ------------------------------------------------------------------------------
module "iam_role" {
  source  = "git::https://github.com/raringgroup/terraform-aws-iam-role.git?ref=v0.1.1"
  context = module.iam_role_context.self

  assume_role_actions      = var.assume_role_actions
  assume_role_conditions   = var.assume_role_conditions
  instance_profile_enabled = var.instance_profile_enabled
  managed_policy_arns      = var.managed_policy_arns
  max_session_duration     = var.max_session_duration
  path                     = var.role_path
  permissions_boundary     = var.role_permissions_boundary
  policy_description       = var.policy_description
  policy_document_count    = var.policy_document_count
  policy_documents         = local.policy_documents
  principals               = merge(local.default_principals, var.principals)
  role_description         = var.role_description
  tags_enabled             = var.tags_enabled
  use_fullname             = var.use_fullname
}
