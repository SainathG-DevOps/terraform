resource "aws_route53_record" "medplus" {
# count  = 10
  for_each = aws_instance.medplus # EC2 output will become input to R53.
  zone_id = var.zone_id
  name    = "${each.key}.${var.domain_name}" #mongodb.gdops92.shop
  type    = "A"
  ttl     = 1
  records = [each.value.private_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "frontend" {
  count = contains(keys(var.instances), "frontend") ? 1 : 0
  zone_id = var.zone_id
  name    = "${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [lookup(aws_instance.medplus, "frontend").public_ip]
  allow_overwrite = true
}
