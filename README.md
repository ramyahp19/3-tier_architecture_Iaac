# 3-Tier Architecture on AWS (Terraform)

This project deploys a clean and simple **3-tier architecture** on AWS using **Terraform**. It provisions a VPC, public and private subnets, Internet Gateway, NAT Gateway, Route Tables, Security Groups, an App EC2 instance, and a DB instance (EC2/RDS) as per the repository:


---

## 🏗 Architecture Overview

This Terraform setup creates the following architecture:

### **VPC**

* CIDR: `10.0.0.0/24`

### **Subnets**

* **Public Subnet:** `10.0.0.0/25` (Web/App Layer)
* **Private Subnet:** `10.0.0.128/25` (DB Layer)

### **Networking Components**

* **Internet Gateway (IGW):** Enables internet access for public resources.
* **NAT Gateway:** Allows private subnet instances to access the internet securely.
* **Public Route Table:** Routes `0.0.0.0/0` → IGW.
* **Private Route Table:** Routes `0.0.0.0/0` → NAT Gateway.

### **Compute**

* **App Server (EC2):** Deployed in the public subnet.
* **Database Server (EC2/RDS):** Deployed in the private subnet.
* **Security Groups:** Web → App → DB controlled access.

---

## 🚀 Deployment Steps

### 1️⃣ Configure AWS CLI

```
aws configure
```

### 2️⃣ Clone the Repository

```
git clone https://github.com/ramyahp19/3-tier_architecture_Iaac.git
cd 3-tier_architecture_Iaac
```

### 3️⃣ Initialize Terraform

```
terraform init
```

### 4️⃣ Validate Configuration

```
terraform validate
```

### 5️⃣ Preview Deployment Plan

```
terraform plan
```

### 6️⃣ Apply to Deploy Infrastructure

```
terraform apply
```

Type **yes** when prompted.

---

## 🧹 Cleanup (Destroy Infrastructure)

```
terraform destroy
```

---

## 📌 Notes

* Update values in **terraform.tfvars** as needed.
* Do NOT commit `.tfstate` files or AWS credentials.
* Ensure your IAM user has permissions for EC2, VPC, Subnets, IGW, NAT, Route Tables, and Security Groups.

---

## ✔ Output

A fully functional **3-tier AWS infrastructure** deployed using Terraform:

* Web Layer → App Layer → DB Layer
* Complete networking setup
* Modular and reusable IaC structure
