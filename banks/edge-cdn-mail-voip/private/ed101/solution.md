```bash
grep -n 'LEGACY_DRIFT_ED101' /etc/dovecot/conf.d/90-flow.conf
sed -i 's|LEGACY_DRIFT_ED101|namespace flow|g' /etc/dovecot/conf.d/90-flow.conf
cat /etc/dovecot/conf.d/90-flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-flow.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
