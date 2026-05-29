# 🛡️ Aws-Ec2-Bastion-Host

A secure bastion host (jump server) setup for managing access to private infrastructure, integrating AWS Systems Manager (SSM) Agent for session-based connectivity without exposing SSH ports publicly.

---

## 📋 Overview

This repository contains the configuration and setup files for a **Bastion Host** — a hardened, single-purpose server that acts as a secure entry point to a private network. It uses the **Amazon SSM Agent** to allow authenticated, auditable access without requiring open inbound SSH ports.

---

## 📁 Repository Structure

```
Bastion_host/
├── .ssh/                   # SSH configuration and authorized keys
├── 2159_mochi_space/       # Workspace / project-specific configurations
├── snap/amazon-ssm-agent/  # AWS Systems Manager Agent (snap package)
├── .bash_history           # Shell command history (for audit/reference)
├── .bashrc                 # Bash shell configuration and aliases
├── .gitconfig              # Git configuration
├── .lesshst                # Less command history
└── .profile                # Login shell environment settings
```

---

## 🚀 Getting Started

### Prerequisites

- An AWS account with appropriate IAM permissions
- An EC2 instance designated as the bastion host
- AWS CLI installed and configured locally
- `snap` package manager (for SSM Agent installation)

### SSM Agent Setup

The Amazon SSM Agent is managed via snap:

```bash
# Install the SSM Agent
sudo snap install amazon-ssm-agent --classic

# Enable and start the agent
sudo snap start amazon-ssm-agent

# Check status
sudo snap services amazon-ssm-agent
```

### Starting a Session (No SSH required)

```bash
# Start an SSM session to the bastion host
aws ssm start-session --target <instance-id>

# Port forwarding via SSM
aws ssm start-session \
  --target <instance-id> \
  --document-name AWS-StartPortForwardingSession \
  --parameters '{"portNumber":["22"],"localPortNumber":["9999"]}'
```

### SSH Access (Traditional)

```bash
# Connect via SSH through the bastion
ssh -i ~/.ssh/your-key.pem -J ec2-user@<bastion-ip> ec2-user@<private-host-ip>
```

---

## 🔐 Security Considerations

- **No inbound SSH (port 22)** should be open on the security group when using SSM.
- All sessions are **logged and auditable** via AWS CloudTrail and SSM Session Manager.
- IAM roles should follow the **principle of least privilege**.
- Rotate SSH keys and review `.ssh/authorized_keys` regularly.
- `.bash_history` is included for audit purposes — avoid storing sensitive commands.

---

## ⚙️ Configuration

Key configuration files:

| File | Purpose |
|------|---------|
| `.bashrc` | Shell aliases, environment variables, prompt customization |
| `.profile` | Login environment setup (PATH, exports) |
| `.gitconfig` | Git user settings and preferences |
| `.ssh/` | SSH keys, `authorized_keys`, and `config` for tunneling |

---

## 📡 Architecture

```
Developer / Admin
      │
      │  AWS SSM Session  (or SSH)
      ▼
┌─────────────┐
│ Bastion Host│  ◄── This repo
│  (EC2)      │
└──────┬──────┘
       │  Private Network
       ▼
┌─────────────────────┐
│  Private EC2s / RDS │
│  Internal Services  │
└─────────────────────┘
```

---

## 🛠️ Maintenance

```bash
# Update the SSM Agent
sudo snap refresh amazon-ssm-agent

# View SSM Agent logs
sudo tail -f /var/log/amazon/ssm/amazon-ssm-agent.log
```

---

## 📄 License

This project is for internal infrastructure use. Please review your organization's security policies before deploying.

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-change`)
3. Commit your changes (`git commit -m 'Add your change'`)
4. Push to the branch (`git push origin feature/your-change`)
5. Open a Pull Request
