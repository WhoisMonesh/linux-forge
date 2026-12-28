```bash
ufw allow 123/udp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow NTP Time (123/udp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
