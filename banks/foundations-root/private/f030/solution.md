```bash
grep -n 'LEGACY_SUDO_RULE_f030' /etc/sudoers.d/storage-op
sed -i 's|LEGACY_SUDO_RULE_f030|storage-op ALL=(ALL) NOPASSWD:/usr/sbin/lvextend|g' /etc/sudoers.d/storage-op
chmod 0440 /etc/sudoers.d/storage-op
cat /etc/sudoers.d/storage-op
```

**Root cause & fix:** The pre-staged file `/etc/sudoers.d/storage-op` contained a drifted/misconfigured value (`LEGACY_SUDO_RULE_f030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0440` satisfies least-privilege policy.
