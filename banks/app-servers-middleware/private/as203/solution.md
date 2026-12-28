```bash
grep -n '19999' /etc/pm2/analytics.json
sed -i 's|19999|8703|g' /etc/pm2/analytics.json
cat /etc/pm2/analytics.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/analytics.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
