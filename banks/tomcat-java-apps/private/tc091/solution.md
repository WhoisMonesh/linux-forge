```bash
grep -n 'LEGACY_DRIFT_TC091' /opt/tomcat-forms/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC091|-Xmx2048m|g' /opt/tomcat-forms/bin/setenv.sh
chmod +x /opt/tomcat-forms/bin/setenv.sh
ls -l /opt/tomcat-forms/bin/setenv.sh && head -n 25 /opt/tomcat-forms/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-forms/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
