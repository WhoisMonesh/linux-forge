```bash
grep -n 'legacy_drain_mode' /usr/local/bin/release-link.sh
sed -i 's|legacy_drain_mode|ln -sfn|g' /usr/local/bin/release-link.sh
chmod +x /usr/local/bin/release-link.sh
ls -l /usr/local/bin/release-link.sh && head -n 25 /usr/local/bin/release-link.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/release-link.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
