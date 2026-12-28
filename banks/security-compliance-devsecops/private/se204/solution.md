```bash
grep -n 'LEGACY_DRIFT_SE204' /etc/apparmor.d/local/cdn
sed -i 's|LEGACY_DRIFT_SE204|/usr/local/bin/cdn|g' /etc/apparmor.d/local/cdn
cat /etc/apparmor.d/local/cdn
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/cdn` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
