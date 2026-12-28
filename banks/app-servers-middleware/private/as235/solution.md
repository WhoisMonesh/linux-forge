```bash
grep -n '19999' /etc/pm2/geo.json
sed -i 's|19999|8735|g' /etc/pm2/geo.json
cat /etc/pm2/geo.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/geo.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
