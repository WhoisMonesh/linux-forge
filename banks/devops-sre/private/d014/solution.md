```bash
grep -n 'LEGACY_DRIFT_D014' /usr/local/bin/sudo-audit.sh
sed -i 's|LEGACY_DRIFT_D014|/etc/sudoers|g' /usr/local/bin/sudo-audit.sh
chmod +x /usr/local/bin/sudo-audit.sh
ls -l /usr/local/bin/sudo-audit.sh && head -n 25 /usr/local/bin/sudo-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/sudo-audit.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
