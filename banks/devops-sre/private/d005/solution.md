```bash
grep -n 'legacy_drain_mode' /usr/local/bin/svc-watch.sh
sed -i 's|legacy_drain_mode|systemctl is-active|g' /usr/local/bin/svc-watch.sh
chmod +x /usr/local/bin/svc-watch.sh
ls -l /usr/local/bin/svc-watch.sh && head -n 25 /usr/local/bin/svc-watch.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/svc-watch.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
