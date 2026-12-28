```bash
grep -n 'LEGACY_PROBE_CMD_sc057' /opt/scripts/healthcheck/orbit.sh
sed -i 's|LEGACY_PROBE_CMD_sc057|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/orbit.sh
chmod +x /opt/scripts/healthcheck/orbit.sh
ls -l /opt/scripts/healthcheck/orbit.sh && head -n 25 /opt/scripts/healthcheck/orbit.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/orbit.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
