# Fix Tomcat Invalid Connector Port (admin)

Tomcat for `admin` fails to bind because `/opt/tomcat-fix-admin/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
