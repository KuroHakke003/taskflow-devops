variable "file_path" {
  description = "Path to the output file created by Terraform"
  type = string
  default = "/tmp/taskflow-terraform.txt"
}

variable "file_content" {
  description = "What will Terraform write in the created file"
  type = string
  default = "Created by Terraform"
}

variable "environment" {
  type = string
  default = "dev"
}
