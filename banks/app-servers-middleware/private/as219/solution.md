```bash
grep -n '19999' /etc/pm2/dashboard.json
sed -i 's|19999|8719|g' /etc/pm2/dashboard.json
cat /etc/pm2/dashboard.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/dashboard.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
