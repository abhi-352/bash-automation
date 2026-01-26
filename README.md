🚀 Bash Automation: End-to-End Website Deployment on AWS EC2
📌 Project Overview

This project demonstrates end-to-end DevOps automation using Bash scripting to deploy a static website on an AWS EC2 instance.
Instead of manually installing dependencies, configuring the server, setting up Apache, and deploying files, everything is automated using a single Bash script.
With one command, the complete infrastructure setup and deployment is performed automatically.

📂 Project Structure
bash-automation/
│
├── script.sh        # Main automation script
├── website/         # Static website files (HTML/CSS)
└── README.md


🎯 Objective

Automate the full deployment lifecycle:
Server setup
Web server installation
Code deployment
SSL configuration
Live website hosting
All without manual intervention.

⚙️ Tech Stack
Tool	Purpose
Linux (Ubuntu)	Server environment
Bash	Automation scripting
Apache2	Web server
Git & GitHub	Source code management
AWS EC2	Cloud hosting
OpenSSL	Self-signed SSL certificate
systemctl	Service management

🔄 What This Script Automates

Step-by-step process
Updates system packages
Installs Apache automatically (if not installed)
Installs Git automatically
Clones project from GitHub repository
Deploys website files to /var/www/html
Generates self-signed SSL certificate
Enables HTTPS (port 443)
Restarts Apache service
Verifies service health
Displays public IP for access

🚀 How to Run

1. Connect to EC2
ssh ubuntu@<your-ec2-ip>

2. Clone repository
git clone https://github.com/the-sahilsuman/bash-automation.git
cd bash-automation

3. Make script executable
chmod +x script.sh

4. Run script
./script.sh

🌐 Output

After execution:
Apache installed
Website deployed
HTTPS enabled
Website live at: https://<EC2-Public-IP>

💡 Key Features

✔ Fully automated deployment
✔ Idempotent script (safe to rerun)
✔ SSL enabled (HTTPS)
✔ No manual setup required
✔ Cloud-based hosting
✔ One-command deployment
