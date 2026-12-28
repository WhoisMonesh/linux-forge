```bash
grep -n 'LEGACY_DRIFT_T082' /opt/terraform/modules/opensearch/main.tf
sed -i 's|LEGACY_DRIFT_T082|module "opensearch"|g' /opt/terraform/modules/opensearch/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/opensearch/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/opensearch/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
