```bash
grep -n 'LEGACY_PROBE_CMD_sc017' /opt/scripts/healthcheck/cobalt.sh
sed -i 's|LEGACY_PROBE_CMD_sc017|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/cobalt.sh
chmod +x /opt/scripts/healthcheck/cobalt.sh
ls -l /opt/scripts/healthcheck/cobalt.sh && head -n 25 /opt/scripts/healthcheck/cobalt.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/cobalt.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
