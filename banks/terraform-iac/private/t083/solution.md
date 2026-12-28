```bash
grep -n 'LEGACY_DRIFT_T083' /opt/terraform/modules/kafka_msk/main.tf
sed -i 's|LEGACY_DRIFT_T083|module "kafka_msk"|g' /opt/terraform/modules/kafka_msk/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/kafka_msk/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/kafka_msk/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
