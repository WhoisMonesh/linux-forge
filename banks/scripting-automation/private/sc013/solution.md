```bash
grep -n 'LEGACY_PROBE_CMD_sc013' /opt/scripts/healthcheck/carbon.sh
sed -i 's|LEGACY_PROBE_CMD_sc013|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/carbon.sh
chmod +x /opt/scripts/healthcheck/carbon.sh
ls -l /opt/scripts/healthcheck/carbon.sh && head -n 25 /opt/scripts/healthcheck/carbon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/carbon.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
