# Fix Tomcat Invalid Connector Port (assets)

Tomcat for `assets` fails to bind because `/opt/tomcat-fix-assets/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
