# Fix Tomcat Invalid Connector Port (cms)

Tomcat for `cms` fails to bind because `/opt/tomcat-fix-cms/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
