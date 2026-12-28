```bash
grep -n 'LEGACY_DRIFT_S098' /etc/ssh/sshd_config.d/04-agentfwd.conf
sed -i 's|LEGACY_DRIFT_S098|AllowAgentForwarding no|g' /etc/ssh/sshd_config.d/04-agentfwd.conf
cat /etc/ssh/sshd_config.d/04-agentfwd.conf
```

**Root cause & fix:** The pre-staged file `/etc/ssh/sshd_config.d/04-agentfwd.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_S098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
