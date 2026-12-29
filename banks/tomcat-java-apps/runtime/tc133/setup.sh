#!/usr/bin/env bash
mkdir -p /opt/tomcat-cdn/conf
cat <<'EOF' > /opt/tomcat-cdn/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc133) -->
<Context>
  <Resource old_tomcat_opt auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/cdn" />
</Context>
EOF
