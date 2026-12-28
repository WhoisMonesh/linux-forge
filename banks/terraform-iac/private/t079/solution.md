```bash
grep -n 'LEGACY_DRIFT_T079' /opt/terraform/modules/lambda_fn/main.tf
sed -i 's|LEGACY_DRIFT_T079|module "lambda_fn"|g' /opt/terraform/modules/lambda_fn/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/lambda_fn/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/lambda_fn/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
