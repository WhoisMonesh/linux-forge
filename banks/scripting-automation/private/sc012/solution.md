```bash
grep -n 'LEGACY_PROBE_CMD_sc012' /opt/scripts/healthcheck/bridge.sh
sed -i 's|LEGACY_PROBE_CMD_sc012|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/bridge.sh
chmod +x /opt/scripts/healthcheck/bridge.sh
ls -l /opt/scripts/healthcheck/bridge.sh && head -n 25 /opt/scripts/healthcheck/bridge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/bridge.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
