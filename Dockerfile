FROM jenkins/jenkins:2.529-jdk21

# Switch to root to install dependencies if needed (optional)
USER root

# Switch back to jenkins user
USER jenkins

# Copy the built plugin into the plugins directory
# Note: Jenkins looks for plugins in /usr/share/jenkins/ref/plugins used by the install-plugins.sh script
# or allows copying directly to /var/jenkins_home/plugins.
# Using /usr/share/jenkins/ref/plugins is the standard way for pre-loading.

COPY --chown=jenkins:jenkins target/ownership.hpi /usr/share/jenkins/ref/plugins/ownership.hpi

# Skip the setup wizard to get straight to testing
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"
