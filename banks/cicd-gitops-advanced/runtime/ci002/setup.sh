#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/beta
cat <<'EOF' > /opt/gitops/gitlab/beta/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-beta | cicd-gitops-advanced/ci002)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing beta
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
