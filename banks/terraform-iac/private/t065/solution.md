```bash
grep -n 'LEGACY_DRIFT_T065' /opt/terraform/modules/alb/main.tf
sed -i 's|LEGACY_DRIFT_T065|module "alb"|g' /opt/terraform/modules/alb/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/alb/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/alb/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
