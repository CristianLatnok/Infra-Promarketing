output "s3_bucket_id" {
  description = "ID del bucket S3"
  value       = aws_s3_bucket.static_content.id
}

output "s3_bucket_arn" {
  description = "ARN del bucket S3"
  value       = aws_s3_bucket.static_content.arn
}

output "s3_bucket_domain_name" {
  description = "Nombre de dominio del bucket S3"
  value       = aws_s3_bucket.static_content.bucket_domain_name
}

output "cloudfront_distribution_id" {
  description = "ID de la distribución CloudFront"
  value       = aws_cloudfront_distribution.static_content.id
}

output "cloudfront_domain_name" {
  description = "Nombre de dominio de CloudFront"
  value       = aws_cloudfront_distribution.static_content.domain_name
}

output "cloudfront_hosted_zone_id" {
  description = "ID de la zona hospedada de CloudFront"
  value       = aws_cloudfront_distribution.static_content.hosted_zone_id
}
