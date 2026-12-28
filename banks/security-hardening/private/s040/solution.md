```bash
ufw deny 3306/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure External MySQL (3306/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
