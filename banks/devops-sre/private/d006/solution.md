```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/nginx-reload.sh
sed -i 's|deprecated_sre_opt|nginx -t|g' /usr/local/bin/nginx-reload.sh
chmod +x /usr/local/bin/nginx-reload.sh
ls -l /usr/local/bin/nginx-reload.sh && head -n 25 /usr/local/bin/nginx-reload.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/nginx-reload.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
