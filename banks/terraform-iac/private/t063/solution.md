```bash
grep -n 'LEGACY_DRIFT_T063' /opt/terraform/modules/rds/main.tf
sed -i 's|LEGACY_DRIFT_T063|module "rds"|g' /opt/terraform/modules/rds/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/rds/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/rds/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
