# Fix Tomcat Insufficient 64m Heap OOM (dashboard)

Production incident on **`dashboard`**: `/opt/tomcat-fix-dashboard/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
