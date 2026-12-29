```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/route-dump.sh
sed -i 's|deprecated_sre_opt|ip route|g' /usr/local/bin/route-dump.sh
chmod +x /usr/local/bin/route-dump.sh
ls -l /usr/local/bin/route-dump.sh && head -n 25 /usr/local/bin/route-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/route-dump.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
