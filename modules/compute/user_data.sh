#!/bin/bash

# Update the system
dnf update -y

# Install Nginx
dnf install nginx -y

# Enable and start Nginx
systemctl enable nginx
systemctl start nginx

# Create the web page
cat <<EOF > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>HUG Lagos/Ibadan Terraform Challenge (Week 3)</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            text-align: center;
            padding-top: 100px;
        }

        h1 {
            color: #232F3E;
        }

        h2 {
            color: #FF9900;
        }

        p {
            font-size: 18px;
            color: #555;
        }
    </style>
</head>
<body>
    <h1>Anna Ozor</h1>
    <h2>HUG Lagos/Ibadan Terraform Challenge (Week 3)</h2>
    <p>Two-Tier AWS Infrastructure Provisioned with Terraform</p>
</body>
</html>
EOF