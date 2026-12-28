```bash
grep -n 'LEGACY_PROBE_CMD_sc039' /opt/scripts/healthcheck/kernel.sh
sed -i 's|LEGACY_PROBE_CMD_sc039|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/kernel.sh
chmod +x /opt/scripts/healthcheck/kernel.sh
ls -l /opt/scripts/healthcheck/kernel.sh && head -n 25 /opt/scripts/healthcheck/kernel.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/kernel.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
