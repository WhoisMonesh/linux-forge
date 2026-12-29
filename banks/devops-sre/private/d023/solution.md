```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/ip-dump.sh
sed -i 's|deprecated_sre_opt|ip addr|g' /usr/local/bin/ip-dump.sh
chmod +x /usr/local/bin/ip-dump.sh
ls -l /usr/local/bin/ip-dump.sh && head -n 25 /usr/local/bin/ip-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/ip-dump.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
