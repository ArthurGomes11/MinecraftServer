/*
CASO QUEIRA IMPLEMENTAR UMA PASTA DE MOD
*/

/*
resource "aws_s3_bucket" "mods_bucket" {
  bucket = "mc-servidor-bucket-arthur-1234"
  tags = merge(local.tags, {
    Name = "${var.mc_name}_bucket"
  })
}


resource "aws_s3_object" "obj_bucket" {
    bucket = aws_s3_bucket.mods_bucket.id
    key = "mods.zip"
    source = "assets/mods/mods.zip"
}
*/