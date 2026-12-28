# Fix Tomcat Invalid Connector Port (dashboard)

Tomcat for `dashboard` fails to bind because `/opt/tomcat-fix-dashboard/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
