```bash
grep -n 'LEGACY_SUDO_RULE_f032' /etc/sudoers.d/dns-mgr
sed -i 's|LEGACY_SUDO_RULE_f032|dns-mgr ALL=(ALL) NOPASSWD:/usr/bin/dig|g' /etc/sudoers.d/dns-mgr
chmod 0440 /etc/sudoers.d/dns-mgr
cat /etc/sudoers.d/dns-mgr
```

**Root cause & fix:** The pre-staged file `/etc/sudoers.d/dns-mgr` contained a drifted/misconfigured value (`LEGACY_SUDO_RULE_f032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0440` satisfies least-privilege policy.
