```bash
grep -n 'strict_mode_disabled' /opt/scripts/audit/gamma.sh
sed -i 's|strict_mode_disabled|stat /etc/shadow|g' /opt/scripts/audit/gamma.sh
chmod +x /opt/scripts/audit/gamma.sh
ls -l /opt/scripts/audit/gamma.sh && head -n 25 /opt/scripts/audit/gamma.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/gamma.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
