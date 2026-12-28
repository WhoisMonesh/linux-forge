```bash
grep -n 'STALE_ADDR_AP118' /etc/apache2/conf-available/proxy-oauth.conf
sed -i 's|STALE_ADDR_AP118|127.0.0.1:9257/oauth|g' /etc/apache2/conf-available/proxy-oauth.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-oauth.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
