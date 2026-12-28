```bash
grep -n '19999' /etc/pm2/booking.json
sed -i 's|19999|8710|g' /etc/pm2/booking.json
cat /etc/pm2/booking.json
```

**Root cause & fix:** The pre-staged file `/etc/pm2/booking.json` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
