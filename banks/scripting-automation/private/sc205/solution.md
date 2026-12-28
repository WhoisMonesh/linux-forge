```bash
grep -n 'LEGACY_DRIFT_SC205' /opt/scripts/audit/falcon.sh
sed -i 's|LEGACY_DRIFT_SC205|stat /etc/shadow|g' /opt/scripts/audit/falcon.sh
chmod +x /opt/scripts/audit/falcon.sh
ls -l /opt/scripts/audit/falcon.sh && head -n 25 /opt/scripts/audit/falcon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/falcon.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
