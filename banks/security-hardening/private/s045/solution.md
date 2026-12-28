```bash
ufw deny 6379/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Unauth Redis (6379/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
