```bash
ufw deny 445/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure SMB (445/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
