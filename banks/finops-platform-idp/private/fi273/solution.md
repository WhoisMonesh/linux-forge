```bash
grep -n 'LEGACY_DRIFT_FI273' /opt/idp/finops/crm.yaml
sed -i 's|LEGACY_DRIFT_FI273|team: crm|g' /opt/idp/finops/crm.yaml
cat /opt/idp/finops/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
