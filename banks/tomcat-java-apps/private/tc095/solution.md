```bash
grep -n 'LEGACY_DRIFT_TC095' /opt/tomcat-geo/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC095|-Xmx1024m|g' /opt/tomcat-geo/bin/setenv.sh
chmod +x /opt/tomcat-geo/bin/setenv.sh
ls -l /opt/tomcat-geo/bin/setenv.sh && head -n 25 /opt/tomcat-geo/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-geo/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
