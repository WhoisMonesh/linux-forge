```bash
grep -n 'LEGACY_DRIFT_T038' /opt/terraform/vars/min_nodes.tf
sed -i 's|LEGACY_DRIFT_T038|variable "min_nodes"|g' /opt/terraform/vars/min_nodes.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/min_nodes.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/min_nodes.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
