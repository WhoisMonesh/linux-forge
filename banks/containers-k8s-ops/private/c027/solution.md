```bash
grep -n 'probes_unconfigured' /opt/compose/web-nginx/docker-compose.yml
sed -i 's|probes_unconfigured|web-nginx:|g' /opt/compose/web-nginx/docker-compose.yml
cat /opt/compose/web-nginx/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/web-nginx/docker-compose.yml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
