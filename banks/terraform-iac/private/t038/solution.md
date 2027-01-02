```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/min_nodes.tf
sed -i 's|variable "legacy_region_var"|variable "min_nodes"|g' /opt/terraform/vars/min_nodes.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/min_nodes.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/min_nodes.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
