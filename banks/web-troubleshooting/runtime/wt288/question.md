# Fix Tomcat Insufficient 64m Heap OOM (billing)

Tomcat for `billing` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-billing/bin/setenv.sh`.
