# terraform {
#   backend "s3" {
#     bucket         = "my-tf-state-bucket"
#     key            = var.env == "prod" ? "prod/terraform.tfstate" : "dev/terraform.tfstate"
#     region         = "us-east-1"
#     dynamodb_table = "terraform-locks"
#   }
# }
terraform {
    backend "s3" {}
}