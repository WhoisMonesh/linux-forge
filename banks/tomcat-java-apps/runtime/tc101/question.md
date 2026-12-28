# Tomcat JVM Heap & G1GC Tuning (512m) for images

Create executable `/opt/tomcat-images/bin/setenv.sh` configuring `-Xms512m -Xmx512m -XX:+UseG1GC`.
