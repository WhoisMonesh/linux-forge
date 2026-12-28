```bash
grep -n 'LEGACY_DRIFT_RH117' /etc/systemd/system/watch-job.path
sed -i 's|LEGACY_DRIFT_RH117|PathChanged=/opt/watch/job|g' /etc/systemd/system/watch-job.path
cat /etc/systemd/system/watch-job.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-job.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
