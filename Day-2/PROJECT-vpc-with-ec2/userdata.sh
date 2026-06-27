#!/bin/bash
set -euo pipefail

log() { echo "[userdata] $(date '+%Y-%m-%d %H:%M:%S') $*"; }
fail() { log "ERROR: $*" >&2; exit 1; }

log "Updating package lists..."
apt update || fail "apt update failed"

log "Installing Apache..."
apt install -y apache2 || fail "Failed to install apache2"

# Get the instance ID using the instance metadata
log "Fetching instance metadata..."
INSTANCE_ID=$(curl -sf --retry 3 --retry-delay 2 http://169.254.169.254/latest/meta-data/instance-id) \
  || INSTANCE_ID="unknown (metadata unavailable)"

# Install the AWS CLI
log "Installing AWS CLI..."
apt install -y awscli || log "WARNING: Failed to install awscli, continuing without it"

# Download the images from S3 bucket
#aws s3 cp s3://myterraformprojectbucket2023/project.webp /var/www/html/project.png --acl public-read

# Create a simple HTML file with the portfolio content and display the images
log "Writing index.html..."
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>My Portfolio</title>
  <style>
    /* Add animation and styling for the text */
    @keyframes colorChange {
      0% { color: red; }
      50% { color: green; }
      100% { color: blue; }
    }
    h1 {
      animation: colorChange 2s infinite;
    }
  </style>
</head>
<body>
  <h1>Terraform Project Server 1</h1>
  <h2>Instance ID: <span style="color:green">$INSTANCE_ID</span></h2>
  <p>Welcome to Abhishek Veeramalla's Channel</p>

</body>
</html>
EOF

# Start Apache and enable it on boot
log "Starting Apache..."
systemctl start apache2 || fail "Failed to start apache2"
systemctl enable apache2 || fail "Failed to enable apache2"

log "Userdata setup completed successfully."