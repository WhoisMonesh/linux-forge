```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/secret-scan.sh
sed -i 's|deprecated_sre_opt|chmod 0600|g' /usr/local/bin/secret-scan.sh
chmod +x /usr/local/bin/secret-scan.sh
ls -l /usr/local/bin/secret-scan.sh && head -n 25 /usr/local/bin/secret-scan.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/secret-scan.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
