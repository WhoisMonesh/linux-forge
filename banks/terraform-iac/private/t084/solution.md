```bash
grep -n 'LEGACY_DRIFT_T084' /opt/terraform/modules/cloudwatch/main.tf
sed -i 's|LEGACY_DRIFT_T084|module "cloudwatch"|g' /opt/terraform/modules/cloudwatch/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/cloudwatch/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/cloudwatch/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
