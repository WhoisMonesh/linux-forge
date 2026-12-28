```bash
grep -n 'LEGACY_DRIFT_T044' /opt/terraform/vars/redis_node_type.tf
sed -i 's|LEGACY_DRIFT_T044|variable "redis_node_type"|g' /opt/terraform/vars/redis_node_type.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/redis_node_type.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/redis_node_type.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
