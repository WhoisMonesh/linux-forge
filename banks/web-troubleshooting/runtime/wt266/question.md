# Fix Tomcat Invalid Connector Port (export)

Tomcat for `export` fails to bind because `/opt/tomcat-fix-export/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
