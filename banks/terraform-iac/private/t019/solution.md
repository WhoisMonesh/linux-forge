```bash
grep -n 'resource "aws_route53_zone" "deprecated_old"' /opt/terraform/resources/aws_route53_zone_corp.tf
sed -i 's|resource "aws_route53_zone" "deprecated_old"|resource "aws_route53_zone" "corp"|g' /opt/terraform/resources/aws_route53_zone_corp.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_route53_zone_corp.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_route53_zone_corp.tf` contained a drifted/misconfigured value (`resource "aws_route53_zone" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
