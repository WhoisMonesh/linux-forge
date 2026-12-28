```bash
ufw deny 139/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure NetBIOS (139/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
