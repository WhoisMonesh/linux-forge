# Fix Tomcat Insufficient 64m Heap OOM (events)

Production incident on **`events`**: `/opt/tomcat-fix-events/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
