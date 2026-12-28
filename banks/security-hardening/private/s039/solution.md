```bash
ufw deny 2375/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Unencrypted Docker API (2375/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
