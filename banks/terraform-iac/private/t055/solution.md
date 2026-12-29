```bash
grep -n 'variable "deprecated_var"' /opt/terraform/vars/kms_rotation.tf
sed -i 's|variable "deprecated_var"|variable "kms_rotation"|g' /opt/terraform/vars/kms_rotation.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/kms_rotation.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/kms_rotation.tf` contained a drifted/misconfigured value (`variable "deprecated_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
