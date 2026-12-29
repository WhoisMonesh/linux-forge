```bash
grep -n 'insecure_default_opt' /etc/ssh/sshd_config.d/04-agentfwd.conf
sed -i 's|insecure_default_opt|AllowAgentForwarding no|g' /etc/ssh/sshd_config.d/04-agentfwd.conf
cat /etc/ssh/sshd_config.d/04-agentfwd.conf
```

**Root cause & fix:** The pre-staged file `/etc/ssh/sshd_config.d/04-agentfwd.conf` contained a drifted/misconfigured value (`insecure_default_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
