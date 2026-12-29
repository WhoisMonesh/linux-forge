```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/cpu-check.sh
sed -i 's|deprecated_sre_opt|nproc|g' /usr/local/bin/cpu-check.sh
chmod +x /usr/local/bin/cpu-check.sh
ls -l /usr/local/bin/cpu-check.sh && head -n 25 /usr/local/bin/cpu-check.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/cpu-check.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
