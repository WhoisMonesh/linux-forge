```bash
grep -n 'LEGACY_PROBE_CMD_sc045' /opt/scripts/healthcheck/lunar.sh
sed -i 's|LEGACY_PROBE_CMD_sc045|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/lunar.sh
chmod +x /opt/scripts/healthcheck/lunar.sh
ls -l /opt/scripts/healthcheck/lunar.sh && head -n 25 /opt/scripts/healthcheck/lunar.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/lunar.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
