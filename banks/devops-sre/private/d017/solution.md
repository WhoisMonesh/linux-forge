```bash
grep -n 'legacy_drain_mode' /usr/local/bin/docker-clean.sh
sed -i 's|legacy_drain_mode|docker ps|g' /usr/local/bin/docker-clean.sh
chmod +x /usr/local/bin/docker-clean.sh
ls -l /usr/local/bin/docker-clean.sh && head -n 25 /usr/local/bin/docker-clean.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/docker-clean.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
