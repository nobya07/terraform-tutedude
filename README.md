# DevOps Assignment – Terraform Deployment

## Part 1:
Flask (Backend) and Express (Frontend) are deployed on a single EC2 instance using Terraform.
Docker is installed using user_data and both containers run on different ports.

Frontend → Port 3000  
Backend → Port 5000  

Access:
http://EC2_PUBLIC_IP:3000  
http://EC2_PUBLIC_IP:5000  

---

## Part 2:
Flask and Express are deployed on two separate EC2 instances using Terraform.

A custom VPC, Subnet, Route Table and Security Group are created.
Backend and Frontend run on different EC2 instances.
Frontend communicates with Backend using private IP.

Access:
Frontend → http://FRONTEND_PUBLIC_IP:3000  
Backend → http://BACKEND_PUBLIC_IP:5000  

---

## Commands:
terraform init  
terraform apply  
terraform destroy  
