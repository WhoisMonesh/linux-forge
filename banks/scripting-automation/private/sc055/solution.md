```bash
grep -n 'LEGACY_PROBE_CMD_sc055' /opt/scripts/healthcheck/oasis.sh
sed -i 's|LEGACY_PROBE_CMD_sc055|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/oasis.sh
chmod +x /opt/scripts/healthcheck/oasis.sh
ls -l /opt/scripts/healthcheck/oasis.sh && head -n 25 /opt/scripts/healthcheck/oasis.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/oasis.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
