```bash
grep -n 'LEGACY_PROBE_CMD_sc016' /opt/scripts/healthcheck/cloud.sh
sed -i 's|LEGACY_PROBE_CMD_sc016|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/cloud.sh
chmod +x /opt/scripts/healthcheck/cloud.sh
ls -l /opt/scripts/healthcheck/cloud.sh && head -n 25 /opt/scripts/healthcheck/cloud.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/cloud.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
