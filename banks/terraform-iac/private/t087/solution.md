```bash
grep -n 'LEGACY_DRIFT_T087' /opt/terraform/modules/secrets_mgr/main.tf
sed -i 's|LEGACY_DRIFT_T087|module "secrets_mgr"|g' /opt/terraform/modules/secrets_mgr/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/secrets_mgr/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/secrets_mgr/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
