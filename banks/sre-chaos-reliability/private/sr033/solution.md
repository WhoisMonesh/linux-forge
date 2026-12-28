```bash
grep -n 'LEGACY_DRIFT_SR033' /opt/chaos/pod/evt.yaml
sed -i 's|LEGACY_DRIFT_SR033|name: kill-evt|g' /opt/chaos/pod/evt.yaml
cat /opt/chaos/pod/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
