```bash
grep -n 'LEGACY_DRIFT_RH241' /etc/tmpfiles.d/job.conf
sed -i 's|LEGACY_DRIFT_RH241|/run/job|g' /etc/tmpfiles.d/job.conf
cat /etc/tmpfiles.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/job.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
