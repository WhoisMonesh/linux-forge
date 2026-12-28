```bash
grep -n 'LEGACY_PROBE_CMD_sc019' /opt/scripts/healthcheck/core.sh
sed -i 's|LEGACY_PROBE_CMD_sc019|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/core.sh
chmod +x /opt/scripts/healthcheck/core.sh
ls -l /opt/scripts/healthcheck/core.sh && head -n 25 /opt/scripts/healthcheck/core.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/core.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
