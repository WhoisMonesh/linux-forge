```bash
grep -n 'LEGACY_DRIFT_FI087' /opt/idp/crossplane/crm.yaml
sed -i 's|LEGACY_DRIFT_FI087|name: crm-db|g' /opt/idp/crossplane/crm.yaml
cat /opt/idp/crossplane/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
