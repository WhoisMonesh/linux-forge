```bash
grep -n 'LEGACY_PROBE_CMD_sc033' /opt/scripts/healthcheck/harbor.sh
sed -i 's|LEGACY_PROBE_CMD_sc033|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/harbor.sh
chmod +x /opt/scripts/healthcheck/harbor.sh
ls -l /opt/scripts/healthcheck/harbor.sh && head -n 25 /opt/scripts/healthcheck/harbor.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/harbor.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
