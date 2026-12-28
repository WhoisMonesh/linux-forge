```bash
grep -n 'LEGACY_PROBE_CMD_sc043' /opt/scripts/healthcheck/legacy.sh
sed -i 's|LEGACY_PROBE_CMD_sc043|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/legacy.sh
chmod +x /opt/scripts/healthcheck/legacy.sh
ls -l /opt/scripts/healthcheck/legacy.sh && head -n 25 /opt/scripts/healthcheck/legacy.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/legacy.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
