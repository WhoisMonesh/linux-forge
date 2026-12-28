```bash
grep -n 'LEGACY_PROBE_CMD_sc029' /opt/scripts/healthcheck/frost.sh
sed -i 's|LEGACY_PROBE_CMD_sc029|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/frost.sh
chmod +x /opt/scripts/healthcheck/frost.sh
ls -l /opt/scripts/healthcheck/frost.sh && head -n 25 /opt/scripts/healthcheck/frost.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/frost.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
