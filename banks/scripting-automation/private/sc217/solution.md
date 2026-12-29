```bash
grep -n 'deprecated_script_val' /opt/scripts/audit/jade.sh
sed -i 's|deprecated_script_val|stat /etc/shadow|g' /opt/scripts/audit/jade.sh
chmod +x /opt/scripts/audit/jade.sh
ls -l /opt/scripts/audit/jade.sh && head -n 25 /opt/scripts/audit/jade.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/jade.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
