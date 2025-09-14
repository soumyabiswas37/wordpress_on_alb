terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

terraform {
  backend "s3" {
    bucket = "backendbucket29072025093736"
    region = "us-east-1"
    key = "state/terraform.tfstate"
    dynamodb_table = "dynamodbtable29072025093736"
  }
}

provider aws {
    region = "us-east-1"
}