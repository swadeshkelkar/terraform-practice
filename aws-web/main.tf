provider "aws" {
  profile = "tf-learn"
  region = "ap-south-1"
  default_tags {
    tags = {
        Project = "terraform-practice"
        ManagedBy = "terraform"
    }
  }
}