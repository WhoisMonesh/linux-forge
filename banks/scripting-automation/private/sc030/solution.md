```bash
grep -n 'LEGACY_PROBE_CMD_sc030' /opt/scripts/healthcheck/fusion.sh
sed -i 's|LEGACY_PROBE_CMD_sc030|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/fusion.sh
chmod +x /opt/scripts/healthcheck/fusion.sh
ls -l /opt/scripts/healthcheck/fusion.sh && head -n 25 /opt/scripts/healthcheck/fusion.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/fusion.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
