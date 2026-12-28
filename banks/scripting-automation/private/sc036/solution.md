```bash
grep -n 'LEGACY_PROBE_CMD_sc036' /opt/scripts/healthcheck/iron.sh
sed -i 's|LEGACY_PROBE_CMD_sc036|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/iron.sh
chmod +x /opt/scripts/healthcheck/iron.sh
ls -l /opt/scripts/healthcheck/iron.sh && head -n 25 /opt/scripts/healthcheck/iron.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/iron.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
