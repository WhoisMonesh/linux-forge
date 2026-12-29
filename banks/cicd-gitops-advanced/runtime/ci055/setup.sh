#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/oasis
cat <<'EOF' > /opt/gitops/gitlab/oasis/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-oasis | cicd-gitops-advanced/ci055)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing oasis
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
