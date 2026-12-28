```bash
grep -n 'LEGACY_PROBE_CMD_sc049' /opt/scripts/healthcheck/mesh.sh
sed -i 's|LEGACY_PROBE_CMD_sc049|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/mesh.sh
chmod +x /opt/scripts/healthcheck/mesh.sh
ls -l /opt/scripts/healthcheck/mesh.sh && head -n 25 /opt/scripts/healthcheck/mesh.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/mesh.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
