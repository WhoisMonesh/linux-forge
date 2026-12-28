```bash
grep -n 'LEGACY_DRIFT_T076' /opt/terraform/modules/cloudfront/main.tf
sed -i 's|LEGACY_DRIFT_T076|module "cloudfront"|g' /opt/terraform/modules/cloudfront/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/cloudfront/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/cloudfront/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
