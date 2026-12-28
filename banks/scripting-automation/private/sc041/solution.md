```bash
grep -n 'LEGACY_PROBE_CMD_sc041' /opt/scripts/healthcheck/lantern.sh
sed -i 's|LEGACY_PROBE_CMD_sc041|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/lantern.sh
chmod +x /opt/scripts/healthcheck/lantern.sh
ls -l /opt/scripts/healthcheck/lantern.sh && head -n 25 /opt/scripts/healthcheck/lantern.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/lantern.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
