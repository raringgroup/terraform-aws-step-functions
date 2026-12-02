## ----------------------------------------------------------------------------
## Copyright 2026 Raring Group LLC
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
## ----------------------------------------------------------------------------
##
##  examples/complete/_outputs.tf
##
##  Output values.
## ----------------------------------------------------------------------------

output "state_machine_id" {
  description = "State machine ID"
  value       = module.step_function.state_machine_id
}

output "state_machine_arn" {
  description = "State machine ARN"
  value       = module.step_function.state_machine_arn
}

output "state_machine_creation_date" {
  description = "State machine creation date"
  value       = module.step_function.state_machine_creation_date
}

output "state_machine_status" {
  description = "State machine status"
  value       = module.step_function.state_machine_status
}

output "role_arn" {
  description = "The ARN of the IAM role created for the Step Function"
  value       = module.step_function.role_arn
}

output "role_name" {
  description = "The name of the IAM role created for the Step Function"
  value       = module.step_function.role_name
}
