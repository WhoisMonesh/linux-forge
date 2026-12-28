```bash
grep -n 'LEGACY_DRIFT_ED147' /etc/squid/conf.d/cms.conf
sed -i 's|LEGACY_DRIFT_ED147|allow_cms|g' /etc/squid/conf.d/cms.conf
cat /etc/squid/conf.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
