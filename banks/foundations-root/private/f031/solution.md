```bash
grep -n 'LEGACY_SUDO_RULE_f031' /etc/sudoers.d/container-op
sed -i 's|LEGACY_SUDO_RULE_f031|container-op ALL=(ALL) NOPASSWD:/usr/bin/docker|g' /etc/sudoers.d/container-op
chmod 0440 /etc/sudoers.d/container-op
cat /etc/sudoers.d/container-op
```

**Root cause & fix:** The pre-staged file `/etc/sudoers.d/container-op` contained a drifted/misconfigured value (`LEGACY_SUDO_RULE_f031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0440` satisfies least-privilege policy.
