```bash
ufw deny 111/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure RPCBind (111/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
