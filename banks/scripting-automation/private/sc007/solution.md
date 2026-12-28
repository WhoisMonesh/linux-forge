```bash
grep -n 'LEGACY_PROBE_CMD_sc007' /opt/scripts/healthcheck/theta.sh
sed -i 's|LEGACY_PROBE_CMD_sc007|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/theta.sh
chmod +x /opt/scripts/healthcheck/theta.sh
ls -l /opt/scripts/healthcheck/theta.sh && head -n 25 /opt/scripts/healthcheck/theta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/theta.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
