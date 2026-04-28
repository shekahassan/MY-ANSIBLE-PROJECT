# Quick Reference Guide - MY-ANSIBLE-PROJECT

## Project Layout

```
MY-ANSIBLE-PROJECT/
├── README.md
├── .gitignore
├── ansible-playbooks/
│   ├── ansible.cfg
│   ├── inventory.ini
│   ├── 01-install_webserver_packages.yml
│   ├── 02-install_web_services.yml
│   ├── 03-copy_configurations.yml
│   ├── 04-test_connectivity.yml
│   └── 05-create_engineers_group.yml
├── user-management/
│   ├── user-management.yaml
│   ├── vars/
│   │   └── users.yaml
│   └── files/keys/
│       ├── alice.pub
│       ├── bob.pub
│       ├── charlie.pub
│       └── diana.pub
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── inventory.tpl
│   └── inventory.ini
└── archived-playbooks/
    ├── 01-archived-initial-setup.yml
    ├── vars/
    │   └── users.yaml
    └── files/keys/
```

## Quick Start

### 1. Setup SSH Keys
```bash
# Generate SSH keys for engineers
ssh-keygen -t rsa -b 4096 -f ~/.ssh/my-project.pem -N ""

# Copy public keys to user-management/files/keys/
cp ~/.ssh/my-project.pub user-management/files/keys/
```

### 2. Update Inventory
Edit `ansible-playbooks/inventory.ini` with your actual server IPs:
```ini
[webserver]
YOUR_WEBSERVER_IP ansible_user=ubuntu

[database]
YOUR_DB_IP ansible_user=ubuntu

[dxb]
YOUR_DXB_IP ansible_user=ec2-user
```

### 3. Run Playbooks
```bash
cd ansible-playbooks

# Test connectivity
ansible-playbook -i inventory.ini 04-test_connectivity.yml

# Install packages
ansible-playbook -i inventory.ini 01-install_webserver_packages.yml

# Create engineers group and users
ansible-playbook -i inventory.ini 05-create_engineers_group.yml

# Manage users from user-management
cd ../user-management
ansible-playbook -i ../ansible-playbooks/inventory.ini user-management.yaml
```

### 4. Terraform Deployment
```bash
cd terraform

# Initialize Terraform
terraform init

# Review changes
terraform plan

# Apply infrastructure
terraform apply
```

## Key Features

- ✅ Multi-host management (webserver, database, dxb groups)
- ✅ Engineers group/user creation with password authentication
- ✅ SSH key-based and password authentication
- ✅ Terraform infrastructure as code
- ✅ Conditional OS-based tasks (Ubuntu/RHEL)
- ✅ Archived playbooks for version control

## Playbook Descriptions

| Playbook | Purpose |
|----------|---------|
| 01-install_webserver_packages.yml | Install Git, Nginx, Apache on webservers |
| 02-install_web_services.yml | Install web services on DXB region (RHEL) |
| 03-copy_configurations.yml | Copy config files to remote hosts |
| 04-test_connectivity.yml | Test host connectivity and gather facts |
| 05-create_engineers_group.yml | Create engineers group with users |

## Modifying the Project

To adapt this project for a different use case:

1. **Change group name**: Replace "engineers" with your group name (e.g., "finance", "marketing")
2. **Update user list**: Modify `vars/users.yaml` with your users
3. **Adjust inventory**: Update `inventory.ini` with your server IPs
4. **Modify playbooks**: Adapt task names and configurations as needed
5. **Rename directories**: Use descriptive names for archived versions

## Troubleshooting

### SSH Connection Issues
- Verify SSH key permissions: `chmod 400 ~/.ssh/my-project.pem`
- Check inventory SSH user matches OS (ubuntu for Ubuntu, ec2-user for RHEL)
- Ensure hosts are reachable: `ping [host-ip]`

### Ansible Errors
- Run with verbose: `ansible-playbook -i inventory.ini playbook.yml -v`
- Check inventory syntax: `ansible-inventory -i inventory.ini --list`
- Test connectivity first: `ansible all -i inventory.ini -m ping`

### Terraform Issues
- Check credentials: `aws sts get-caller-identity`
- Verify region: `cat terraform/variables.tf`
- Use remote backend for team collaboration
