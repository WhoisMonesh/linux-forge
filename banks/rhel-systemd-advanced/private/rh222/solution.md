```bash
grep -n 'LEGACY_DRIFT_RH222' /etc/tmpfiles.d/file.conf
sed -i 's|LEGACY_DRIFT_RH222|/run/file|g' /etc/tmpfiles.d/file.conf
cat /etc/tmpfiles.d/file.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/file.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
