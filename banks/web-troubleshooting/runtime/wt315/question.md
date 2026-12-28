# Fix Tomcat Insufficient 64m Heap OOM (geo)

Production incident on **`geo`**: `/opt/tomcat-fix-geo/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
