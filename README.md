# To-do List API (Python) + Terraform AWS

Project ini menyiapkan infrastruktur AWS otomatis dengan Terraform:
- API Gateway (HTTP API)
- EC2 (menjalankan FastAPI)
- RDS MySQL

Setelah `terraform apply`, API CRUD task bisa dipanggil via API Gateway.

## Struktur

- `app/`: source API lokal (yang sudah dibuat sebelumnya)
- `terraform/`: infrastruktur sebagai kode (IaC)

## Cara Pakai Terraform

1. Masuk ke folder Terraform:
```bash
cd terraform
```

2. Copy file variabel:
```bash
cp terraform.tfvars.example terraform.tfvars
```

3. Edit `terraform.tfvars` lalu isi minimal:
- `db_password` (wajib, password RDS)
- `ec2_key_name` (opsional, untuk SSH)
- `allowed_ingress_cidr` (disarankan batasi ke IP kamu, bukan `0.0.0.0/0`)

4. Jalankan provisioning:
```bash
terraform init
terraform plan
terraform apply
```

5. Ambil output:
```bash
terraform output
```

Output penting:
- `api_gateway_url`
- `ec2_public_ip`
- `rds_endpoint`

## Test API

Contoh test:
```bash
curl $(terraform output -raw api_gateway_url)/tasks
```

Create task:
```bash
curl -X POST "$(terraform output -raw api_gateway_url)/tasks" \
  -H "Content-Type: application/json" \
  -d "{\"title\":\"Belajar Terraform\",\"description\":\"Provision AWS\",\"is_done\":false}"
```

## Hapus Infrastruktur

Kalau sudah selesai:
```bash
terraform destroy
```

## Catatan

- Resource AWS ini berbiaya (EC2, RDS, API Gateway, EIP).
- Untuk environment production:
  - batasi security group ingress
  - aktifkan backup/snapshot RDS
  - pertimbangkan ALB + private instance + WAF
