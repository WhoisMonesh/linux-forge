```bash
grep -n 'LEGACY_DRIFT_T067' /opt/terraform/modules/iam_role/main.tf
sed -i 's|LEGACY_DRIFT_T067|module "iam_role"|g' /opt/terraform/modules/iam_role/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/iam_role/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/iam_role/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
