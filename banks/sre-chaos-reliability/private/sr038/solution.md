```bash
grep -n 'LEGACY_DRIFT_SR038' /opt/chaos/pod/flag.yaml
sed -i 's|LEGACY_DRIFT_SR038|name: kill-flag|g' /opt/chaos/pod/flag.yaml
cat /opt/chaos/pod/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
