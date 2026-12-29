```bash
grep -n 'deprecated_script_val' /opt/scripts/audit/flare.sh
sed -i 's|deprecated_script_val|stat /etc/shadow|g' /opt/scripts/audit/flare.sh
chmod +x /opt/scripts/audit/flare.sh
ls -l /opt/scripts/audit/flare.sh && head -n 25 /opt/scripts/audit/flare.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/flare.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
