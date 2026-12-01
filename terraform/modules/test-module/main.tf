resource "local_file" "module_test" {
  filename = "/tmp/terraform-module-test.txt"
  content = var.file_content
}
