```bash
grep -n 'LEGACY_DRIFT_TC086' /opt/tomcat-export/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC086|-Xmx768m|g' /opt/tomcat-export/bin/setenv.sh
chmod +x /opt/tomcat-export/bin/setenv.sh
ls -l /opt/tomcat-export/bin/setenv.sh && head -n 25 /opt/tomcat-export/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-export/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
