```bash
ufw deny 135/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure MSRPC (135/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
