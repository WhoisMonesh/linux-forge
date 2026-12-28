```bash
grep -n 'LEGACY_PROBE_CMD_sc009' /opt/scripts/healthcheck/apex.sh
sed -i 's|LEGACY_PROBE_CMD_sc009|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/apex.sh
chmod +x /opt/scripts/healthcheck/apex.sh
ls -l /opt/scripts/healthcheck/apex.sh && head -n 25 /opt/scripts/healthcheck/apex.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/apex.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
