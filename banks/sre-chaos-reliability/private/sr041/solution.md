```bash
grep -n 'LEGACY_DRIFT_SR041' /opt/chaos/pod/fw.yaml
sed -i 's|LEGACY_DRIFT_SR041|name: kill-fw|g' /opt/chaos/pod/fw.yaml
cat /opt/chaos/pod/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
