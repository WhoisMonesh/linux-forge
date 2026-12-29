```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/hash-verify.sh
sed -i 's|deprecated_sre_opt|sha256sum|g' /usr/local/bin/hash-verify.sh
chmod +x /usr/local/bin/hash-verify.sh
ls -l /usr/local/bin/hash-verify.sh && head -n 25 /usr/local/bin/hash-verify.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/hash-verify.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
