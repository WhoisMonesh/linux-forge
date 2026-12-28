```bash
grep -n 'LEGACY_SUDO_RULE_f028' /etc/sudoers.d/fw-operator
sed -i 's|LEGACY_SUDO_RULE_f028|fw-operator ALL=(ALL) NOPASSWD:/usr/sbin/ufw|g' /etc/sudoers.d/fw-operator
chmod 0440 /etc/sudoers.d/fw-operator
cat /etc/sudoers.d/fw-operator
```

**Root cause & fix:** The pre-staged file `/etc/sudoers.d/fw-operator` contained a drifted/misconfigured value (`LEGACY_SUDO_RULE_f028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0440` satisfies least-privilege policy.
