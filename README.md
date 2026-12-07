# terraform-aws-practice

[English](#english) | [Bahasa Indonesia](#bahasa-indonesia)

---

## English

This repo is where I document my hands-on practice with **Terraform on AWS**. Instead of keeping everything in one big config, I split it into small, focused folders—starting from basic variables all the way to remote state and multi-environment workspaces.

### What's inside

| Folder | Focus | Highlights |
| --- | --- | --- |
| [`1.variables/`](./1.variables) | Input Variables | Provisioning an EC2 instance using variables and `terraform.tfvars.example` instead of hardcoding values. |
| [`2.modularity/`](./2.modularity) | Modules | Wrapping the EC2 config into a reusable local module (`modules/ec2_instance`) with `variables.tf` and `outputs.tf`. |
| [`3.backendRemoteAndStateLocking/`](./3.backendRemoteAndStateLocking) | Remote Backend & Locking | Moving `terraform.tfstate` out of local disk to an encrypted **S3** bucket with **DynamoDB** state locking. |
| [`4.workspaces/`](./4.workspaces) | Workspaces | Managing separate environments (`stg`, `uat`, `prod`) from the same codebase with different instance types per workspace. |

### Running any example locally

Make sure you have [Terraform](https://developer.hashicorp.com/terraform/downloads) and configured AWS credentials (`aws configure` or environment variables) before running these.

1. Pick a folder, e.g.:
   ```bash
   cd 1.variables
   ```
2. If there's a `terraform.tfvars.example`, copy it to `terraform.tfvars` and fill in your own values (like AMI ID and instance type):
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Initialize, preview, and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
4. Don't forget to tear down resources when you're done practicing so you don't get billed:
   ```bash
   terraform destroy
   ```

> **Note:** Local `.terraform/` directories, `*.tfstate*` files, and `*.tfvars` are git-ignored on purpose so provider binaries and sensitive values don't end up in the repo. For `3.backendRemoteAndStateLocking/`, you'll need to point `backend.tf` to your own S3 bucket and DynamoDB table.

---

## Bahasa Indonesia

Repo ini adalah catatan praktik saya belajar **Terraform di AWS**. Materinya saya pecah per folder berdasarkan topik—mulai dari pemakaian variabel dasar, bikin module, sampai remote state dan workspace untuk multi-environment.

### Isi repo

| Folder | Topik | Ringkasan |
| --- | --- | --- |
| [`1.variables/`](./1.variables) | Input Variables | Bikin EC2 instance pakai variable dan `terraform.tfvars.example` supaya konfigurasi nggak di-hardcode. |
| [`2.modularity/`](./2.modularity) | Modules | Memecah konfigurasi EC2 jadi local module (`modules/ec2_instance`) lengkap dengan `variables.tf` dan `outputs.tf`. |
| [`3.backendRemoteAndStateLocking/`](./3.backendRemoteAndStateLocking) | Remote Backend & Locking | Menyimpan `terraform.tfstate` di **S3** (terenkripsi) dan mengaktifkan state locking pakai **DynamoDB**. |
| [`4.workspaces/`](./4.workspaces) | Workspaces | Mengelola beberapa environment (`stg`, `uat`, `prod`) dari satu konfigurasi dengan ukuran instance yang berbeda per workspace. |

### Cara coba di lokal

Pastikan [Terraform](https://developer.hashicorp.com/terraform/downloads) sudah terpasang dan kredensial AWS sudah dikonfigurasi (`aws configure` atau environment variables).

1. Masuk ke salah satu folder, misalnya:
   ```bash
   cd 1.variables
   ```
2. Kalau ada `terraform.tfvars.example`, salin jadi `terraform.tfvars` lalu isi nilainya (misalnya AMI ID dan instance type):
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Jalankan init, plan, lalu apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
4. Setelah selesai latihan, hapus resource-nya supaya nggak kena biaya AWS:
   ```bash
   terraform destroy
   ```

> **Catatan:** Folder `.terraform/`, file `*.tfstate*`, dan `*.tfvars` sengaja masuk `.gitignore` agar binary provider dan data sensitif nggak ikut ke-push. Khusus untuk `3.backendRemoteAndStateLocking/`, sesuaikan nama bucket S3 dan tabel DynamoDB di `backend.tf` dengan milik kamu sendiri.
