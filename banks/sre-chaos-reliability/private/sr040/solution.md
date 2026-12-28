```bash
grep -n 'LEGACY_DRIFT_SR040' /opt/chaos/pod/form.yaml
sed -i 's|LEGACY_DRIFT_SR040|name: kill-form|g' /opt/chaos/pod/form.yaml
cat /opt/chaos/pod/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
