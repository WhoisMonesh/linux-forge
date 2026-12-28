```bash
grep -n 'LEGACY_SUDO_RULE_f027' /etc/sudoers.d/backup-mgr
sed -i 's|LEGACY_SUDO_RULE_f027|backup-mgr ALL=(ALL) NOPASSWD:/usr/bin/tar|g' /etc/sudoers.d/backup-mgr
chmod 0440 /etc/sudoers.d/backup-mgr
cat /etc/sudoers.d/backup-mgr
```

**Root cause & fix:** The pre-staged file `/etc/sudoers.d/backup-mgr` contained a drifted/misconfigured value (`LEGACY_SUDO_RULE_f027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0440` satisfies least-privilege policy.
