```bash
grep -n 'LEGACY_DRIFT_T068' /opt/terraform/modules/kms_key/main.tf
sed -i 's|LEGACY_DRIFT_T068|module "kms_key"|g' /opt/terraform/modules/kms_key/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/kms_key/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/kms_key/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
