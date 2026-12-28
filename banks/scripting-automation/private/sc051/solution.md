```bash
grep -n 'LEGACY_PROBE_CMD_sc051' /opt/scripts/healthcheck/nexus.sh
sed -i 's|LEGACY_PROBE_CMD_sc051|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/nexus.sh
chmod +x /opt/scripts/healthcheck/nexus.sh
ls -l /opt/scripts/healthcheck/nexus.sh && head -n 25 /opt/scripts/healthcheck/nexus.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/nexus.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
