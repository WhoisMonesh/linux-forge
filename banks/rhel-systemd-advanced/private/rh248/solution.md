```bash
grep -n 'LEGACY_DRIFT_RH248' /etc/tmpfiles.d/meta.conf
sed -i 's|LEGACY_DRIFT_RH248|/run/meta|g' /etc/tmpfiles.d/meta.conf
cat /etc/tmpfiles.d/meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/meta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
