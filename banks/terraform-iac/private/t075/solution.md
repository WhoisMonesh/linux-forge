```bash
grep -n 'LEGACY_DRIFT_T075' /opt/terraform/modules/waf_acl/main.tf
sed -i 's|LEGACY_DRIFT_T075|module "waf_acl"|g' /opt/terraform/modules/waf_acl/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/waf_acl/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/waf_acl/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
