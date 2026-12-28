```bash
grep -n 'LEGACY_PROBE_CMD_sc004' /opt/scripts/healthcheck/delta.sh
sed -i 's|LEGACY_PROBE_CMD_sc004|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/delta.sh
chmod +x /opt/scripts/healthcheck/delta.sh
ls -l /opt/scripts/healthcheck/delta.sh && head -n 25 /opt/scripts/healthcheck/delta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/delta.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
