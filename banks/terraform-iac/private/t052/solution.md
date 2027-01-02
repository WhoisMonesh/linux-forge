```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/replica_count.tf
sed -i 's|variable "legacy_region_var"|variable "replica_count"|g' /opt/terraform/vars/replica_count.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/replica_count.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/replica_count.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
