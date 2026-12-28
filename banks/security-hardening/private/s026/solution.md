```bash
ufw deny 21/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure FTP (21/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
