```bash
grep -n 'LEGACY_DRIFT_SC162' /opt/scripts/logscan/lattice.sh
sed -i 's|LEGACY_DRIFT_SC162|grep -i error /var/log/syslog|g' /opt/scripts/logscan/lattice.sh
chmod +x /opt/scripts/logscan/lattice.sh
ls -l /opt/scripts/logscan/lattice.sh && head -n 25 /opt/scripts/logscan/lattice.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/lattice.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
