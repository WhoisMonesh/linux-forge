```bash
grep -n 'LEGACY_SUDO_RULE_f026' /etc/sudoers.d/log-reader
sed -i 's|LEGACY_SUDO_RULE_f026|log-reader ALL=(ALL) NOPASSWD:/usr/bin/journalctl|g' /etc/sudoers.d/log-reader
chmod 0440 /etc/sudoers.d/log-reader
cat /etc/sudoers.d/log-reader
```

**Root cause & fix:** The pre-staged file `/etc/sudoers.d/log-reader` contained a drifted/misconfigured value (`LEGACY_SUDO_RULE_f026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0440` satisfies least-privilege policy.
