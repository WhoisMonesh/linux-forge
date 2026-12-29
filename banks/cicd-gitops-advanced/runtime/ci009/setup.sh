#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/apex
cat <<'EOF' > /opt/gitops/gitlab/apex/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-apex | cicd-gitops-advanced/ci009)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing apex
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
