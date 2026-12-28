```bash
grep -n 'LEGACY_DRIFT_T078' /opt/terraform/modules/sns_topic/main.tf
sed -i 's|LEGACY_DRIFT_T078|module "sns_topic"|g' /opt/terraform/modules/sns_topic/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/sns_topic/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/sns_topic/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
