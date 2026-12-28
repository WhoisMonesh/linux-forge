```bash
ufw deny 5900/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure VNC (5900/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
