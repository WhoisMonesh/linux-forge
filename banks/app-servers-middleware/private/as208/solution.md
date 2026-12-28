```bash
grep -n '19999' /etc/pm2/billing.json
sed -i 's|19999|8708|g' /etc/pm2/billing.json
cat /etc/pm2/billing.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/billing.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
