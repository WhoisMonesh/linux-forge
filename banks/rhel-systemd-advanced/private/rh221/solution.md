```bash
grep -n 'LEGACY_DRIFT_RH221' /etc/tmpfiles.d/fed.conf
sed -i 's|LEGACY_DRIFT_RH221|/run/fed|g' /etc/tmpfiles.d/fed.conf
cat /etc/tmpfiles.d/fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/fed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
