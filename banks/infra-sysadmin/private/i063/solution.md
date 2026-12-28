```bash
ufw allow 53/udp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow DNS UDP (53/udp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
