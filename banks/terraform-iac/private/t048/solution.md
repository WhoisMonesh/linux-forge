```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/owner_team.tf
sed -i 's|variable "legacy_region_var"|variable "owner_team"|g' /opt/terraform/vars/owner_team.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/owner_team.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/owner_team.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
