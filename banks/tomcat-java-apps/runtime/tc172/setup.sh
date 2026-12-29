#!/usr/bin/env bash
mkdir -p /opt/tomcat-maps/conf
cat <<'EOF' > /opt/tomcat-maps/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc172) -->
<Context>
  <Resource old_tomcat_opt auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/maps" />
</Context>
EOF
