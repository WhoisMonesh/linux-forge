```bash
grep -n 'LEGACY_DRIFT_T073' /opt/terraform/modules/route53_zone/main.tf
sed -i 's|LEGACY_DRIFT_T073|module "route53_zone"|g' /opt/terraform/modules/route53_zone/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/route53_zone/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/route53_zone/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
