```bash
grep -n 'LEGACY_DRIFT_RH207' /etc/tmpfiles.d/ci.conf
sed -i 's|LEGACY_DRIFT_RH207|/run/ci|g' /etc/tmpfiles.d/ci.conf
cat /etc/tmpfiles.d/ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/ci.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
