```bash
grep -n 'LEGACY_PROBE_CMD_sc028' /opt/scripts/healthcheck/forge.sh
sed -i 's|LEGACY_PROBE_CMD_sc028|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/forge.sh
chmod +x /opt/scripts/healthcheck/forge.sh
ls -l /opt/scripts/healthcheck/forge.sh && head -n 25 /opt/scripts/healthcheck/forge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/forge.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
