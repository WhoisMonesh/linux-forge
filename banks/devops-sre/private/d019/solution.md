```bash
grep -n 'legacy_drain_mode' /usr/local/bin/hash-verify.sh
sed -i 's|legacy_drain_mode|sha256sum|g' /usr/local/bin/hash-verify.sh
chmod +x /usr/local/bin/hash-verify.sh
ls -l /usr/local/bin/hash-verify.sh && head -n 25 /usr/local/bin/hash-verify.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/hash-verify.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
