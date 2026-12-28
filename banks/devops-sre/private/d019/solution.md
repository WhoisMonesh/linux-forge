```bash
grep -n 'LEGACY_DRIFT_D019' /usr/local/bin/hash-verify.sh
sed -i 's|LEGACY_DRIFT_D019|sha256sum|g' /usr/local/bin/hash-verify.sh
chmod +x /usr/local/bin/hash-verify.sh
ls -l /usr/local/bin/hash-verify.sh && head -n 25 /usr/local/bin/hash-verify.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/hash-verify.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
