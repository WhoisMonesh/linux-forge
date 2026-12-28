```bash
grep -n 'LEGACY_DRIFT_ED144' /etc/squid/conf.d/chat.conf
sed -i 's|LEGACY_DRIFT_ED144|allow_chat|g' /etc/squid/conf.d/chat.conf
cat /etc/squid/conf.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
