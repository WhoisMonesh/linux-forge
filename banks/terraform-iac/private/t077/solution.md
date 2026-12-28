```bash
grep -n 'LEGACY_DRIFT_T077' /opt/terraform/modules/sqs_queue/main.tf
sed -i 's|LEGACY_DRIFT_T077|module "sqs_queue"|g' /opt/terraform/modules/sqs_queue/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/sqs_queue/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/sqs_queue/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
