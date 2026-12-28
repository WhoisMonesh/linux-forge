```bash
grep -n 'LEGACY_PROBE_CMD_sc035' /opt/scripts/healthcheck/horizon.sh
sed -i 's|LEGACY_PROBE_CMD_sc035|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/horizon.sh
chmod +x /opt/scripts/healthcheck/horizon.sh
ls -l /opt/scripts/healthcheck/horizon.sh && head -n 25 /opt/scripts/healthcheck/horizon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/horizon.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
