```bash
grep -n '19999' /etc/pm2/catalog.json
sed -i 's|19999|8712|g' /etc/pm2/catalog.json
cat /etc/pm2/catalog.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/catalog.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
