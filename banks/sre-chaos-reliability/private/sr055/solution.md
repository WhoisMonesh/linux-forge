```bash
grep -n 'LEGACY_DRIFT_SR055' /opt/chaos/pod/job.yaml
sed -i 's|LEGACY_DRIFT_SR055|name: kill-job|g' /opt/chaos/pod/job.yaml
cat /opt/chaos/pod/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
