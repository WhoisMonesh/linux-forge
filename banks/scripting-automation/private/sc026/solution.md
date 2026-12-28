```bash
grep -n 'LEGACY_PROBE_CMD_sc026' /opt/scripts/healthcheck/fiber.sh
sed -i 's|LEGACY_PROBE_CMD_sc026|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/fiber.sh
chmod +x /opt/scripts/healthcheck/fiber.sh
ls -l /opt/scripts/healthcheck/fiber.sh && head -n 25 /opt/scripts/healthcheck/fiber.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/fiber.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
