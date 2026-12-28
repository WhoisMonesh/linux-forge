```bash
grep -n 'LEGACY_PROBE_CMD_sc052' /opt/scripts/healthcheck/nimbus.sh
sed -i 's|LEGACY_PROBE_CMD_sc052|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/nimbus.sh
chmod +x /opt/scripts/healthcheck/nimbus.sh
ls -l /opt/scripts/healthcheck/nimbus.sh && head -n 25 /opt/scripts/healthcheck/nimbus.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/nimbus.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
