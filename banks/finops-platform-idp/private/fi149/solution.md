```bash
grep -n 'LEGACY_DRIFT_FI149' /opt/idp/keda/crm.yaml
sed -i 's|LEGACY_DRIFT_FI149|name: crm-scale|g' /opt/idp/keda/crm.yaml
cat /opt/idp/keda/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
