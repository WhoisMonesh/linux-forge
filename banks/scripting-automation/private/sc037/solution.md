```bash
grep -n 'LEGACY_PROBE_CMD_sc037' /opt/scripts/healthcheck/jade.sh
sed -i 's|LEGACY_PROBE_CMD_sc037|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/jade.sh
chmod +x /opt/scripts/healthcheck/jade.sh
ls -l /opt/scripts/healthcheck/jade.sh && head -n 25 /opt/scripts/healthcheck/jade.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/jade.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
