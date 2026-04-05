provider "aws" {
  # ... potentially other configuration ...
    region = "us-east-1"
    ignore_tags {
        keys = ["LastScanned"]
  }
}