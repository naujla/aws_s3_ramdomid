
resource "random_id" "name" {
  byte_length  = 10
}


resource "aws_s3_bucket" "s3bucket" {
    bucket = "aws-s3-bucket-${random_id.name.hex}"
    tags = merge(
    var.region_tags,
    {
      name = "s3-bucket"
    }
  )
}

resource "aws_s3_object" "bucket-file" {
  bucket = aws_s3_bucket.s3bucket.id
  source = "./myfile.txt" #local file name
  key = "./mydata.txt" #file name you want it to be uploaded in s3
}