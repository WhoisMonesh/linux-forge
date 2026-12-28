```bash
grep -n 'LEGACY_RESOURCE_t019' /opt/terraform/resources/aws_route53_zone_corp.tf
sed -i 's|LEGACY_RESOURCE_t019|resource "aws_route53_zone" "corp"|g' /opt/terraform/resources/aws_route53_zone_corp.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_route53_zone_corp.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_route53_zone_corp.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
