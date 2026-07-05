# WSL Commands Reference for Terraform Project

## Navigation and Setup

```bash
# Navigate to project directory
cd /mnt/d/HeroVired/Skill-Test3/iac-ngnix-project

# List project files
ls -la

# Check Terraform version
terraform --version

# Check AWS CLI version
aws --version
```

---

## Terraform Commands

```bash
# Initialize Terraform workspace
terraform init

# Validate Terraform configuration
terraform validate

# Format Terraform files
terraform fmt

# View current configuration
terraform show

# Generate and review execution plan
terraform plan

# Apply configuration (with approval)
terraform apply

# Apply configuration automatically
terraform apply -auto-approve

# Destroy all resources
terraform destroy

# Destroy without prompting
terraform destroy -auto-approve

# Output deployment values
terraform output

# Get specific output value
terraform output instance_public_ip

# Refresh state without applying changes
terraform refresh
```

---

## AWS CLI Commands

```bash
# Configure AWS credentials (if needed)
aws configure

# Check current AWS account ID
aws sts get-caller-identity

# List EC2 instances in ap-south-1
aws ec2 describe-instances --region ap-south-1 --query 'Reservations[].Instances[].[InstanceId,InstanceType,State.Name,PublicIpAddress,Tags[?Key==`Name`].Value|[0]]' --output table

# Get instance details by ID
aws ec2 describe-instances --region ap-south-1 --instance-ids i-01398cb5847a2d11a

# List security groups in ap-south-1
aws ec2 describe-security-groups --region ap-south-1

# List VPCs
aws ec2 describe-vpcs --region ap-south-1

# Get instance public IP
aws ec2 describe-instances --region ap-south-1 --instance-ids i-01398cb5847a2d11a --query 'Reservations[].Instances[].PublicIpAddress' --output text

# Terminate instance
aws ec2 terminate-instances --region ap-south-1 --instance-ids i-01398cb5847a2d11a

# Start instance
aws ec2 start-instances --region ap-south-1 --instance-ids i-01398cb5847a2d11a

# Stop instance
aws ec2 stop-instances --region ap-south-1 --instance-ids i-01398cb5847a2d11a
```

---

## SSH Commands

### Prerequisites
1. Ensure you have an EC2 key pair saved locally
2. Set proper permissions on the key file

```bash
# Set proper permissions on SSH key (run once)
chmod 400 /path/to/your/key.pem

# Get the current instance public IP
INSTANCE_IP=$(aws ec2 describe-instances --region ap-south-1 --instance-ids i-01398cb5847a2d11a --query 'Reservations[].Instances[].PublicIpAddress' --output text)

# SSH into the instance
ssh -i /path/to/your/key.pem ubuntu@65.2.70.233

# SSH with verbose output (for debugging)
ssh -vvv -i /path/to/your/key.pem ubuntu@65.2.70.233

# SSH and run command directly
ssh -i /path/to/your/key.pem ubuntu@65.2.70.233 "curl http://localhost"

# SSH and check Nginx status
ssh -i /path/to/your/key.pem ubuntu@65.2.70.233 "systemctl status nginx"

# SSH and view Nginx logs
ssh -i /path/to/your/key.pem ubuntu@65.2.70.233 "tail -f /var/log/nginx/access.log"

# SSH and restart Nginx
ssh -i /path/to/your/key.pem ubuntu@65.2.70.233 "sudo systemctl restart nginx"

# SCP - Copy file from local to remote
scp -i /path/to/your/key.pem /local/file/path ubuntu@65.2.70.233:/remote/file/path

# SCP - Copy file from remote to local
scp -i /path/to/your/key.pem ubuntu@65.2.70.233:/remote/file/path /local/file/path
```

---

## Git Commands

```bash
# Initialize Git repository
git init

# Check Git status
git status

# Add all files to staging
git add .

# Add specific file
git add filename.tf

# Commit changes
git commit -m "Initial Terraform configuration"

# View commit history
git log

# View changes not staged
git diff

# Configure Git user (if needed)
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Add remote repository
git remote add origin https://github.com/yourusername/iac-nginx-project.git

# Push to remote repository
git push -u origin main

# Pull latest changes
git pull origin main

# Create new branch
git checkout -b feature-branch

# Switch branch
git checkout main

# Merge branch
git merge feature-branch

# View remote URLs
git remote -v
```

---

## File and Directory Commands

```bash
# Create directory
mkdir new_directory

# Remove directory
rm -rf directory_name

# Copy file
cp source.tf destination.tf

# Copy directory
cp -r source_dir destination_dir

# Move/rename file
mv old_name.tf new_name.tf

# Create new file
touch newfile.tf

# View file content
cat filename.tf

# View file with line numbers
cat -n filename.tf

# View file page by page
less filename.tf

# Search for text in files
grep "resource" *.tf

# Search recursively
grep -r "aws_instance" .

# Count lines in file
wc -l filename.tf

# Find files
find . -name "*.tf"
```

---

## Network and Verification Commands

```bash
# Test connectivity to instance
ping 65.2.70.233

# Test HTTP connectivity
curl http://65.2.70.233

# Test with verbose output
curl -v http://65.2.70.233

# Test with headers
curl -I http://65.2.70.233

# Check DNS resolution
nslookup 65.2.70.233

# Test port 22 (SSH)
nc -zv 65.2.70.233 22

# Test port 80 (HTTP)
nc -zv 65.2.70.233 80

# Get public IP of current machine
curl -s https://api.ipify.org

# Trace route to instance
traceroute 65.2.70.233
```

---

## Terraform State Management

```bash
# Backup Terraform state
cp terraform.tfstate terraform.tfstate.backup

# List resources in state
terraform state list

# Show resource details
terraform state show aws_instance.nginx_server

# Remove resource from state (dangerous)
terraform state rm aws_instance.nginx_server

# Pull current state from remote
terraform state pull

# Push state to remote
terraform state push
```

---

## Logging and Debugging

```bash
# Enable Terraform debug logging
export TF_LOG=DEBUG
terraform apply

# Disable debug logging
export TF_LOG=

# Set log file
export TF_LOG_PATH=/tmp/terraform.log

# View Terraform plan in JSON format
terraform plan -json > plan.json

# View formatted plan output
terraform plan -out=tfplan
terraform show tfplan

# Check Terraform configuration for errors
terraform validate

# Format check
terraform fmt -check
```

---

## Combined Workflow Examples

### Complete deployment workflow
```bash
cd /mnt/d/HeroVired/Skill-Test3/iac-ngnix-project
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
terraform output
```

### Check deployment and test
```bash
# Get the public IP
PUBLIC_IP=$(terraform output -raw instance_public_ip)

# Test HTTP access
curl http://$PUBLIC_IP

# SSH into instance
ssh -i /path/to/key.pem ubuntu@$PUBLIC_IP
```

### Cleanup
```bash
terraform destroy -auto-approve
rm -rf .terraform
rm terraform.tfstate*
rm .terraform.lock.hcl
```

### Git workflow
```bash
git init
git add .
git commit -m "Terraform Nginx deployment configuration"
git remote add origin https://github.com/yourusername/iac-nginx-project.git
git push -u origin main
```

---

## Important Notes

1. **SSH Key**: Replace `/path/to/your/key.pem` with actual path to your EC2 key pair
2. **Instance IP**: Replace `65.2.70.233` with actual instance public IP
3. **Instance ID**: Replace `i-01398cb5847a2d11a` with actual instance ID
4. **Region**: Replace `ap-south-1` with your AWS region
5. **GitHub URL**: Replace with your actual repository URL

---

## Troubleshooting

```bash
# Check if SSH key has correct permissions
ls -la ~/.ssh/

# Fix SSH key permissions
chmod 600 ~/.ssh/key.pem

# Test SSH connection with debugging
ssh -vvv -i /path/to/key.pem ubuntu@65.2.70.233

# Check if port 22 is open
sudo ss -tlnp | grep 22

# Check Terraform logs
cat terraform.log

# Verify AWS credentials
aws sts get-caller-identity
```

---

## Environment Variables

```bash
# Set AWS region
export AWS_REGION=ap-south-1

# Set AWS profile
export AWS_PROFILE=default

# Enable Terraform debug
export TF_LOG=DEBUG

# Disable color output
export TF_LOG_PATH=/tmp/terraform.log
```

---

All commands are ready to use in WSL. Copy and paste into your WSL terminal.
