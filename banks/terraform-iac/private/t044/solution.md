```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/redis_node_type.tf
sed -i 's|variable "legacy_region_var"|variable "redis_node_type"|g' /opt/terraform/vars/redis_node_type.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/redis_node_type.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/redis_node_type.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
