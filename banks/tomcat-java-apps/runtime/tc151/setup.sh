#!/usr/bin/env bash
mkdir -p /opt/tomcat-forms/conf
cat <<'EOF' > /opt/tomcat-forms/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc151) -->
<Context>
  <Resource old_tomcat_opt auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/forms" />
</Context>
EOF
