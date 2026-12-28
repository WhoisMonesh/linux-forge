```bash
grep -n 'LEGACY_DRIFT_TC088' /opt/tomcat-files/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC088|-Xmx1280m|g' /opt/tomcat-files/bin/setenv.sh
chmod +x /opt/tomcat-files/bin/setenv.sh
ls -l /opt/tomcat-files/bin/setenv.sh && head -n 25 /opt/tomcat-files/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-files/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
