```bash
grep -n '19999' /etc/pm2/accounts.json
sed -i 's|19999|8701|g' /etc/pm2/accounts.json
cat /etc/pm2/accounts.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/accounts.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
