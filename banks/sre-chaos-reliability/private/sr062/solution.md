```bash
grep -n 'LEGACY_DRIFT_SR062' /opt/chaos/pod/meta.yaml
sed -i 's|LEGACY_DRIFT_SR062|name: kill-meta|g' /opt/chaos/pod/meta.yaml
cat /opt/chaos/pod/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
