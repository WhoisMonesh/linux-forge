# Fix Tomcat Invalid Connector Port (hr)

Tomcat for `hr` fails to bind because `/opt/tomcat-fix-hr/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
