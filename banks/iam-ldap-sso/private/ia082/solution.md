```bash
grep -n 'LEGACY_DRIFT_IA082' /etc/krb5.conf.d/chat.conf
sed -i 's|LEGACY_DRIFT_IA082|CHAT.INTERNAL|g' /etc/krb5.conf.d/chat.conf
cat /etc/krb5.conf.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
