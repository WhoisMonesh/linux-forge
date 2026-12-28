```bash
ufw deny 23/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Telnet (23/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
