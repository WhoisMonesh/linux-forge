```bash
grep -n 'LEGACY_DRIFT_M076' /etc/security/limits.d/www.conf
sed -i 's|LEGACY_DRIFT_M076|www-data soft nofile 65536|g' /etc/security/limits.d/www.conf
cat /etc/security/limits.d/www.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/limits.d/www.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
