resource "local_file" "taskflow_info" {
  filename = var.file_path
  content = var.file_content
  lifecycle {prevent_destroy = true}
}

resource "local_file" "taskflow_dependent" {
  filename = "/tmp/taskflow-dependent.txt"
  content = "Dependent on: ${local_file.taskflow_info.filename}"
}

resource "local_file" "taskflow_explicit" {
  filename = "/tmp/taskflow-explicit.txt"
  content = "test test 123"
  depends_on = [local_file.taskflow_info]
}

resource "local_file" "lifecycle_test" {
  filename = "/tmp/taskflow-lifecycle-test.txt"
  content = "Version 2"
  lifecycle {
    create_before_destroy = true
    ignore_changes = [content]
  }
}

data "local_file" "lifecycle_test" {
  filename = "/tmp/taskflow-lifecycle-test.txt"
}

module "test_module" {
  source = "./modules/test-module"
  file_content = "Hello from root module!"
}
