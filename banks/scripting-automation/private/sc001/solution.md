```bash
grep -n 'LEGACY_PROBE_CMD_sc001' /opt/scripts/healthcheck/alpha.sh
sed -i 's|LEGACY_PROBE_CMD_sc001|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/alpha.sh
chmod +x /opt/scripts/healthcheck/alpha.sh
ls -l /opt/scripts/healthcheck/alpha.sh && head -n 25 /opt/scripts/healthcheck/alpha.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/alpha.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
