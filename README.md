# 🚀 Task 3: Infrastructure as Code (IaC) with Terraform

## 📌 Objective
Learn and implement Infrastructure as Code using **Terraform** to provision a **Docker container** automatically.

---

## 🛠 Tools & Technologies
- Terraform
- Docker

---

## ✅ What This Project Does
Terraform will:
1. Pull the latest **Nginx** Docker image
2. Create a running container
3. Expose Nginx from port `80` → `8082` on the host

---

## 📂 Project Structure
terraform-docker/
├── main.tf # Terraform Docker Provisioning Code
├── terraform.tfstate (auto-created)
└── .terraform/ (auto-created)

## 📂 Execution Steps
## 1.terraform init
Downloads required Docker provider plugins.

## 2.terraform plan
Shows resources Terraform will create.

## 3.terraform apply -auto-approve
This will Pull nginx:latest image and Run container nginx-container and Map ports: 8082:80
 
## we can verify this using the docker command
docker ps

Open in browser:
👉 http://localhost:8082

## 4.Check Terraform State
terraform state list

It Shows tracked resources:
docker_image.nginx_image
docker_container.nginx_container

## 5.Destroy Infrastructure
terraform destroy -auto-approve

It will Removes container and image safely.
