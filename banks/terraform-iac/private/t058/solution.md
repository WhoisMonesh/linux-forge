```bash
grep -n 'LEGACY_DRIFT_T058' /opt/terraform/vars/waf_enabled.tf
sed -i 's|LEGACY_DRIFT_T058|variable "waf_enabled"|g' /opt/terraform/vars/waf_enabled.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/waf_enabled.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/waf_enabled.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
