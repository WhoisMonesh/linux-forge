```bash
grep -n 'LEGACY_DRIFT_RH220' /etc/tmpfiles.d/exp.conf
sed -i 's|LEGACY_DRIFT_RH220|/run/exp|g' /etc/tmpfiles.d/exp.conf
cat /etc/tmpfiles.d/exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/exp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
