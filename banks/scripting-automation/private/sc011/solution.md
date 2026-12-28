```bash
grep -n 'LEGACY_PROBE_CMD_sc011' /opt/scripts/healthcheck/beacon.sh
sed -i 's|LEGACY_PROBE_CMD_sc011|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/beacon.sh
chmod +x /opt/scripts/healthcheck/beacon.sh
ls -l /opt/scripts/healthcheck/beacon.sh && head -n 25 /opt/scripts/healthcheck/beacon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/beacon.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
