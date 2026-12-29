```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/user-audit.sh
sed -i 's|deprecated_sre_opt|/etc/passwd|g' /usr/local/bin/user-audit.sh
chmod +x /usr/local/bin/user-audit.sh
ls -l /usr/local/bin/user-audit.sh && head -n 25 /usr/local/bin/user-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/user-audit.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
