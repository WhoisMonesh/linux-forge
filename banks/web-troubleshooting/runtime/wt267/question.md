# Fix Tomcat Invalid Connector Port (feed)

Tomcat for `feed` fails to bind because `/opt/tomcat-fix-feed/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
