```bash
grep -n 'LEGACY_DRIFT_T050' /opt/terraform/vars/ssh_cidr.tf
sed -i 's|LEGACY_DRIFT_T050|variable "ssh_cidr"|g' /opt/terraform/vars/ssh_cidr.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/ssh_cidr.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/ssh_cidr.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
