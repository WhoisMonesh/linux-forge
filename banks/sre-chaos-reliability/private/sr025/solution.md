```bash
grep -n 'LEGACY_DRIFT_SR025' /opt/chaos/pod/crm.yaml
sed -i 's|LEGACY_DRIFT_SR025|name: kill-crm|g' /opt/chaos/pod/crm.yaml
cat /opt/chaos/pod/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
