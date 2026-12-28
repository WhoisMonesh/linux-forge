```bash
grep -n 'LEGACY_DRIFT_TC085' /opt/tomcat-events/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC085|-Xmx512m|g' /opt/tomcat-events/bin/setenv.sh
chmod +x /opt/tomcat-events/bin/setenv.sh
ls -l /opt/tomcat-events/bin/setenv.sh && head -n 25 /opt/tomcat-events/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-events/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
