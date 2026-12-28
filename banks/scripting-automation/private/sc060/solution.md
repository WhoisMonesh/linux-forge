```bash
grep -n 'LEGACY_PROBE_CMD_sc060' /opt/scripts/healthcheck/peak.sh
sed -i 's|LEGACY_PROBE_CMD_sc060|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/peak.sh
chmod +x /opt/scripts/healthcheck/peak.sh
ls -l /opt/scripts/healthcheck/peak.sh && head -n 25 /opt/scripts/healthcheck/peak.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/peak.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
