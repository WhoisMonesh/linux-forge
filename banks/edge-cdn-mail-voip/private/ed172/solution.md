```bash
grep -n 'LEGACY_DRIFT_ED172' /etc/squid/conf.d/hook.conf
sed -i 's|LEGACY_DRIFT_ED172|allow_hook|g' /etc/squid/conf.d/hook.conf
cat /etc/squid/conf.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/hook.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
