# Example least-privilege IAM role for rotator
resource "aws_iam_role" "rotator" {
  name = "vaultguardian-rotator"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow", Principal = {"Service":"ec2.amazonaws.com"}, Action: "sts:AssumeRole"
    }]
  })
}
