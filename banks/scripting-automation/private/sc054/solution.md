```bash
grep -n 'LEGACY_PROBE_CMD_sc054' /opt/scripts/healthcheck/nova.sh
sed -i 's|LEGACY_PROBE_CMD_sc054|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/nova.sh
chmod +x /opt/scripts/healthcheck/nova.sh
ls -l /opt/scripts/healthcheck/nova.sh && head -n 25 /opt/scripts/healthcheck/nova.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/nova.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
