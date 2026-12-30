output "resource_actions_id" {
  description = "Map of id values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.id }
}
output "resource_actions_action" {
  description = "Map of action values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.action }
}
output "resource_actions_api_version" {
  description = "Map of api_version values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.api_version }
}
output "resource_actions_body" {
  description = "Map of body values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.body }
}
output "resource_actions_headers" {
  description = "Map of headers values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.headers }
}
output "resource_actions_method" {
  description = "Map of method values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.method }
}
output "resource_actions_output" {
  description = "Map of output values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.output }
}
output "resource_actions_query_parameters" {
  description = "Map of query_parameters values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.query_parameters }
}
output "resource_actions_resource_url" {
  description = "Map of resource_url values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.resource_url }
}
output "resource_actions_response_export_values" {
  description = "Map of response_export_values values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.response_export_values }
}
output "resource_actions_retry" {
  description = "Map of retry values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.retry }
}
output "resource_actions_when" {
  description = "Map of when values across all resource_actions, keyed the same as var.resource_actions"
  value       = { for k, v in msgraph_resource_action.resource_actions : k => v.when }
}

