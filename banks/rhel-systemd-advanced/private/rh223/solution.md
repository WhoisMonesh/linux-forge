```bash
grep -n 'LEGACY_DRIFT_RH223' /etc/tmpfiles.d/fin.conf
sed -i 's|LEGACY_DRIFT_RH223|/run/fin|g' /etc/tmpfiles.d/fin.conf
cat /etc/tmpfiles.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/fin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
