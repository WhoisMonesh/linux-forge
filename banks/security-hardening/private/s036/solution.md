```bash
ufw deny 1433/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure MSSQL (1433/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
