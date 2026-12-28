```bash
grep -n 'LEGACY_DRIFT_SR019' /opt/chaos/pod/cert.yaml
sed -i 's|LEGACY_DRIFT_SR019|name: kill-cert|g' /opt/chaos/pod/cert.yaml
cat /opt/chaos/pod/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
