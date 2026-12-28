```bash
grep -n 'LEGACY_DRIFT_FI126' /opt/idp/keda/adm.yaml
sed -i 's|LEGACY_DRIFT_FI126|name: adm-scale|g' /opt/idp/keda/adm.yaml
cat /opt/idp/keda/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
