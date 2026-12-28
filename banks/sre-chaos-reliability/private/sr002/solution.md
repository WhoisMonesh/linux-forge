```bash
grep -n 'LEGACY_DRIFT_SR002' /opt/chaos/pod/adm.yaml
sed -i 's|LEGACY_DRIFT_SR002|name: kill-adm|g' /opt/chaos/pod/adm.yaml
cat /opt/chaos/pod/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
