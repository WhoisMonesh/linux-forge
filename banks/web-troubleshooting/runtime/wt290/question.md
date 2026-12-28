# Fix Tomcat Insufficient 64m Heap OOM (booking)

Production incident on **`booking`**: `/opt/tomcat-fix-booking/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
