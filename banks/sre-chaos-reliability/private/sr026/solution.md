```bash
grep -n 'LEGACY_DRIFT_SR026' /opt/chaos/pod/cron.yaml
sed -i 's|LEGACY_DRIFT_SR026|name: kill-cron|g' /opt/chaos/pod/cron.yaml
cat /opt/chaos/pod/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
