```bash
grep -n 'LEGACY_DRIFT_ED093' /etc/dovecot/conf.d/90-edge.conf
sed -i 's|LEGACY_DRIFT_ED093|namespace edge|g' /etc/dovecot/conf.d/90-edge.conf
cat /etc/dovecot/conf.d/90-edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
