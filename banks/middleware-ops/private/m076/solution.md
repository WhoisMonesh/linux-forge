```bash
grep -n 'deprecated_mw_val' /etc/security/limits.d/www.conf
sed -i 's|deprecated_mw_val|www-data soft nofile 65536|g' /etc/security/limits.d/www.conf
cat /etc/security/limits.d/www.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/limits.d/www.conf` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
