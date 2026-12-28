```bash
grep -n 'LEGACY_PROBE_CMD_sc047' /opt/scripts/healthcheck/meadow.sh
sed -i 's|LEGACY_PROBE_CMD_sc047|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/meadow.sh
chmod +x /opt/scripts/healthcheck/meadow.sh
ls -l /opt/scripts/healthcheck/meadow.sh && head -n 25 /opt/scripts/healthcheck/meadow.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/meadow.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
