```bash
grep -n 'LEGACY_DRIFT_T100' /opt/terraform/security/sg_vault_api.tf
sed -i 's|LEGACY_DRIFT_T100|from_port = 8200|g' /opt/terraform/security/sg_vault_api.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_vault_api.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_vault_api.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
