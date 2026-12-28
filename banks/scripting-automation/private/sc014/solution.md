```bash
grep -n 'LEGACY_PROBE_CMD_sc014' /opt/scripts/healthcheck/cedar.sh
sed -i 's|LEGACY_PROBE_CMD_sc014|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/cedar.sh
chmod +x /opt/scripts/healthcheck/cedar.sh
ls -l /opt/scripts/healthcheck/cedar.sh && head -n 25 /opt/scripts/healthcheck/cedar.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/cedar.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
