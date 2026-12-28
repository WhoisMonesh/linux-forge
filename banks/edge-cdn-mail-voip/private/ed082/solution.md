```bash
grep -n 'LEGACY_DRIFT_ED082' /etc/dovecot/conf.d/90-chat.conf
sed -i 's|LEGACY_DRIFT_ED082|namespace chat|g' /etc/dovecot/conf.d/90-chat.conf
cat /etc/dovecot/conf.d/90-chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
