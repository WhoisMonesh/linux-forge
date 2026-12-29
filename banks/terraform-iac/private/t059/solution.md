```bash
grep -n 'variable "deprecated_var"' /opt/terraform/vars/dns_ttl.tf
sed -i 's|variable "deprecated_var"|variable "dns_ttl"|g' /opt/terraform/vars/dns_ttl.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/dns_ttl.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/dns_ttl.tf` contained a drifted/misconfigured value (`variable "deprecated_var"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
