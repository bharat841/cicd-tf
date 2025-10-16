terraform{
    backend "s3" {
      bucket = "tcicdbucket"
      key = "netework-backend"
      region = "us-east-1"
      dynamodb_table = "backend"
    }
}