```bash
grep -n 'LEGACY_DRIFT_ED079' /etc/dovecot/conf.d/90-cart.conf
sed -i 's|LEGACY_DRIFT_ED079|namespace cart|g' /etc/dovecot/conf.d/90-cart.conf
cat /etc/dovecot/conf.d/90-cart.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-cart.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
