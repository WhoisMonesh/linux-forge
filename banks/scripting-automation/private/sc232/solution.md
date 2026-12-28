```bash
grep -n 'LEGACY_DRIFT_SC232' /opt/scripts/audit/nimbus.sh
sed -i 's|LEGACY_DRIFT_SC232|stat /etc/shadow|g' /opt/scripts/audit/nimbus.sh
chmod +x /opt/scripts/audit/nimbus.sh
ls -l /opt/scripts/audit/nimbus.sh && head -n 25 /opt/scripts/audit/nimbus.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/nimbus.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
