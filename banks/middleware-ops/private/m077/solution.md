```bash
grep -n 'LEGACY_DRIFT_M077' /etc/security/limits.d/pg.conf
sed -i 's|LEGACY_DRIFT_M077|postgres soft nofile 65536|g' /etc/security/limits.d/pg.conf
cat /etc/security/limits.d/pg.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/limits.d/pg.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
