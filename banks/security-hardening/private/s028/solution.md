```bash
ufw deny 69/udp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure TFTP (69/udp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
