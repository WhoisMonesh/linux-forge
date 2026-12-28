```bash
grep -n 'LEGACY_DRIFT_SE241' /etc/apparmor.d/local/job
sed -i 's|LEGACY_DRIFT_SE241|/usr/local/bin/job|g' /etc/apparmor.d/local/job
cat /etc/apparmor.d/local/job
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/job` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
