```bash
grep -n 'LEGACY_PROBE_CMD_sc005' /opt/scripts/healthcheck/epsilon.sh
sed -i 's|LEGACY_PROBE_CMD_sc005|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/epsilon.sh
chmod +x /opt/scripts/healthcheck/epsilon.sh
ls -l /opt/scripts/healthcheck/epsilon.sh && head -n 25 /opt/scripts/healthcheck/epsilon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/epsilon.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
