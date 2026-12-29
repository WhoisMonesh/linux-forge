```bash
grep -n 'variable "deprecated_var"' /opt/terraform/vars/vpc_cidr.tf
sed -i 's|variable "deprecated_var"|variable "vpc_cidr"|g' /opt/terraform/vars/vpc_cidr.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/vpc_cidr.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/vpc_cidr.tf` contained a drifted/misconfigured value (`variable "deprecated_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
