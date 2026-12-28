# Fix Tomcat Insufficient 64m Heap OOM (grpc)

Tomcat for `grpc` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-grpc/bin/setenv.sh`.
