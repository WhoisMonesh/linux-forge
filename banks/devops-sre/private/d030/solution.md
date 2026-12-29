```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/rollback-link.sh
sed -i 's|deprecated_sre_opt|readlink|g' /usr/local/bin/rollback-link.sh
chmod +x /usr/local/bin/rollback-link.sh
ls -l /usr/local/bin/rollback-link.sh && head -n 25 /usr/local/bin/rollback-link.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/rollback-link.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
