# Fix Tomcat Insufficient 64m Heap OOM (forms)

Tomcat for `forms` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-forms/bin/setenv.sh`.
