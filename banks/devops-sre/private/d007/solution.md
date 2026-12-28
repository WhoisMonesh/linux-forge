```bash
grep -n 'LEGACY_DRIFT_D007' /usr/local/bin/ssh-audit.sh
sed -i 's|LEGACY_DRIFT_D007|Failed password|g' /usr/local/bin/ssh-audit.sh
chmod +x /usr/local/bin/ssh-audit.sh
ls -l /usr/local/bin/ssh-audit.sh && head -n 25 /usr/local/bin/ssh-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/ssh-audit.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
