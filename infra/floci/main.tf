resource "aws_s3_bucket" "virto_media" {
  bucket = "virto-commerce-media-local"

  tags = {
    Environment = "floci-local"
    Project     = "virto-commerce"
    ManagedBy   = "terraform"
  }
}
