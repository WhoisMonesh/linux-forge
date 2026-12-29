```bash
grep -n 'variable "deprecated_var"' /opt/terraform/vars/environment.tf
sed -i 's|variable "deprecated_var"|variable "environment"|g' /opt/terraform/vars/environment.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/environment.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/environment.tf` contained a drifted/misconfigured value (`variable "deprecated_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
