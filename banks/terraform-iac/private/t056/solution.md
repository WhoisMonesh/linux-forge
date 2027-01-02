```bash
grep -n 'variable "legacy_region_var"' /opt/terraform/vars/bucket_versioning.tf
sed -i 's|variable "legacy_region_var"|variable "bucket_versioning"|g' /opt/terraform/vars/bucket_versioning.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/bucket_versioning.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/bucket_versioning.tf` contained a drifted/misconfigured value (`variable "legacy_region_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
