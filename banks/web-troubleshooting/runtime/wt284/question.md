# Fix Tomcat Insufficient 64m Heap OOM (api)

Production incident on **`api`**: `/opt/tomcat-fix-api/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
