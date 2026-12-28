```bash
ufw deny 514/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure rsh (514/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
