```bash
grep -n 'LEGACY_DRIFT_O026' /opt/logging/sshd-auth.yml
sed -i 's|LEGACY_DRIFT_O026|name: sshd-auth|g' /opt/logging/sshd-auth.yml
cat /opt/logging/sshd-auth.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/sshd-auth.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
