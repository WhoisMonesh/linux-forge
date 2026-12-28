```bash
grep -n 'LEGACY_DRIFT_T045' /opt/terraform/vars/eks_version.tf
sed -i 's|LEGACY_DRIFT_T045|variable "eks_version"|g' /opt/terraform/vars/eks_version.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/eks_version.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/eks_version.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
