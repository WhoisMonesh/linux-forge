```bash
grep -n 'LEGACY_DRIFT_T034' /opt/terraform/vars/aws_region.tf
sed -i 's|LEGACY_DRIFT_T034|variable "aws_region"|g' /opt/terraform/vars/aws_region.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/aws_region.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/aws_region.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
