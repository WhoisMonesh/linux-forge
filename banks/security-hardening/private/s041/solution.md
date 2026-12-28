```bash
ufw deny 3389/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure RDP (3389/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
