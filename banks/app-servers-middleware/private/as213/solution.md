```bash
grep -n '19999' /etc/pm2/cdn.json
sed -i 's|19999|8713|g' /etc/pm2/cdn.json
cat /etc/pm2/cdn.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/cdn.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
