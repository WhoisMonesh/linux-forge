```bash
ufw deny 1521/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Oracle (1521/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
