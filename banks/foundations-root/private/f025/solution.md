```bash
grep -n 'LEGACY_SUDO_RULE_f025' /etc/sudoers.d/deploy-bot
sed -i 's|LEGACY_SUDO_RULE_f025|deploy-bot ALL=(ALL) NOPASSWD:/usr/bin/systemctl restart nginx|g' /etc/sudoers.d/deploy-bot
chmod 0440 /etc/sudoers.d/deploy-bot
cat /etc/sudoers.d/deploy-bot
```

**Root cause & fix:** The pre-staged file `/etc/sudoers.d/deploy-bot` contained a drifted/misconfigured value (`LEGACY_SUDO_RULE_f025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0440` satisfies least-privilege policy.
