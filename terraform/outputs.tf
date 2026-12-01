output "file_path" {
  value = local_file.taskflow_info.filename
}

output "file_content" {
  value = local_file.taskflow_info.content
}

output "read_file_content" {
  value = data.local_file.lifecycle_test.content
}

output "environment_message" {
  value = var.environment == "prod" ? "Production environment" : "Development Environment"
}

output "environment_uppercase" {
  value = upper(var.environment)
}

output "module_file_path" {
  value = module.test_module.created_file_path
}
