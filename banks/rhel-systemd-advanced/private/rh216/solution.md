```bash
grep -n 'LEGACY_DRIFT_RH216' /etc/tmpfiles.d/docs.conf
sed -i 's|LEGACY_DRIFT_RH216|/run/docs|g' /etc/tmpfiles.d/docs.conf
cat /etc/tmpfiles.d/docs.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/docs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
