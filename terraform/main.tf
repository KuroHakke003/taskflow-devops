resource "local_file" "taskflow_info" {
  filename = var.file_path
  content = var.file_content
}
