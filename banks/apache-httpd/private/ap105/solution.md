```bash
grep -n 'STALE_ADDR_AP105' /etc/apache2/conf-available/proxy-jobs.conf
sed -i 's|STALE_ADDR_AP105|127.0.0.1:9244/jobs|g' /etc/apache2/conf-available/proxy-jobs.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-jobs.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
