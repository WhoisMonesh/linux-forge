```bash
grep -n 'LEGACY_PROBE_CMD_sc023' /opt/scripts/healthcheck/edge.sh
sed -i 's|LEGACY_PROBE_CMD_sc023|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/edge.sh
chmod +x /opt/scripts/healthcheck/edge.sh
ls -l /opt/scripts/healthcheck/edge.sh && head -n 25 /opt/scripts/healthcheck/edge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/edge.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
