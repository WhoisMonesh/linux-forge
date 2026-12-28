```bash
grep -n 'LEGACY_PROBE_CMD_sc010' /opt/scripts/healthcheck/atlas.sh
sed -i 's|LEGACY_PROBE_CMD_sc010|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/atlas.sh
chmod +x /opt/scripts/healthcheck/atlas.sh
ls -l /opt/scripts/healthcheck/atlas.sh && head -n 25 /opt/scripts/healthcheck/atlas.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/atlas.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
