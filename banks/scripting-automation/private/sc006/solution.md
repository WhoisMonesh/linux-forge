```bash
grep -n 'LEGACY_PROBE_CMD_sc006' /opt/scripts/healthcheck/zeta.sh
sed -i 's|LEGACY_PROBE_CMD_sc006|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/zeta.sh
chmod +x /opt/scripts/healthcheck/zeta.sh
ls -l /opt/scripts/healthcheck/zeta.sh && head -n 25 /opt/scripts/healthcheck/zeta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/zeta.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
