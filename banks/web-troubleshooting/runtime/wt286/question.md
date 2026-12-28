# Fix Tomcat Insufficient 64m Heap OOM (audit)

Tomcat for `audit` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-audit/bin/setenv.sh`.
