FROM jenkins/jenkins:2.529-jdk21

# Switch to root to install dependencies if needed (optional)
USER root

# Switch back to jenkins user
USER jenkins

# Install dependencies required by the ownership plugin
RUN jenkins-plugin-cli --plugins \
    matrix-auth \
    font-awesome-api \
    mailer \
    apache-httpcomponents-client-4-api \
    commons-lang3-api \
    plugin-util-api \
    script-security \
    workflow-cps \
    matrix-project \
    caffeine-api \
    ionicons-api

# Copy the built plugin into the plugins directory
COPY --chown=jenkins:jenkins target/ownership.hpi /usr/share/jenkins/ref/plugins/ownership.hpi

# Skip the setup wizard to get straight to testing
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"
