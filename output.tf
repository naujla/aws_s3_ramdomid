output "bucket_name" {
    value = aws_s3_bucket.s3bucket.bucket_domain_name
  
}

output "region" {
  value = var.region
  
}

output "region_tag" {
  value = var.region_tags
}