```bash
grep -n 'LEGACY_DRIFT_SR015' /opt/chaos/pod/cache.yaml
sed -i 's|LEGACY_DRIFT_SR015|name: kill-cache|g' /opt/chaos/pod/cache.yaml
cat /opt/chaos/pod/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
