
/*
resource "aws_iam_policy" "mc_s3_policy" {
  name        = "${var.mc_name}_s3_read_policy"
  description = "Permite que a EC2 leia o bucket do modpack"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:GetObject" 
        ]
        Effect   = "Allow"
        Resource = [
          aws_s3_bucket.mods_bucket.arn,
          "${aws_s3_bucket.mods_bucket.arn}/*" 
        ]
      },
    ]
  })
}
*/
resource "aws_iam_role" "mc_ec2_role" {
  name = "${var.mc_name}_ec2_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = local.tags
}

/*
resource "aws_iam_role_policy_attachment" "mc_s3_attach" {
  role       = aws_iam_role.mc_ec2_role.name
  policy_arn = aws_iam_policy.mc_s3_policy.arn
}
*/

resource "aws_iam_instance_profile" "mc_s3_profile" {
  name = "${var.mc_name}_s3_profile"
  role = aws_iam_role.mc_ec2_role.name
}