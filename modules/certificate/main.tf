resource "aws_acm_certificate" "cert" {
  domain_name               = var.domain_name
  subject_alternative_names = var.subject_alternative_names

  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_route53_record" "cert_validations" {
  depends_on = [aws_acm_certificate.cert]

  for_each = {
    for certs in aws_acm_certificate.cert.domain_validation_options : certs.domain_name => {
      name   = certs.resource_record_name
      record = certs.resource_record_value
      type   = certs.resource_record_type
    }
  }

  zone_id = var.zone_id
  ttl     = 60

  name            = each.value.name
  type            = each.value.type
  records         = [each.value.record]
  allow_overwrite = true
}

resource "aws_acm_certificate_validation" "cert" {
  certificate_arn = aws_acm_certificate.cert.arn

  validation_record_fqdns = [
    for record in aws_route53_record.cert_validations :
    record.fqdn
  ]
}
