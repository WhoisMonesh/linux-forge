```bash
grep -n 'LEGACY_DRIFT_RH204' /etc/tmpfiles.d/cdn.conf
sed -i 's|LEGACY_DRIFT_RH204|/run/cdn|g' /etc/tmpfiles.d/cdn.conf
cat /etc/tmpfiles.d/cdn.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cdn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
