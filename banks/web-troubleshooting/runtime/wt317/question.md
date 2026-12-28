# Fix Tomcat Insufficient 64m Heap OOM (grpc)

Production incident on **`grpc`**: `/opt/tomcat-fix-grpc/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
