# Terraform S3 + CloudFront Static Website Portfolio
> A private Amazon S3 bucket fronted by a global CloudFront CDN with Origin Access Control, provisioned end-to-end with Terraform.

## 📌 Overview
This project hosts a static portfolio website on AWS using Infrastructure as Code. The site content lives in a **fully private** S3 bucket with all public access blocked. A CloudFront distribution serves the content globally over HTTPS and is the only entity permitted to read the bucket, authenticated via **Origin Access Control (OAC)** and a bucket policy scoped to the distribution's ARN. The entire stack — bucket, security controls, content upload, and CDN — is defined declaratively and deployed with three Terraform commands.

## 🏗️ Architecture
![Architecture](architecture.svg)

A user's browser requests the site over HTTPS from the nearest CloudFront edge location. CloudFront signs its origin requests using OAC (SigV4) and fetches objects from the private S3 bucket. The bucket policy allows the `cloudfront.amazonaws.com` service principal **only** when the `AWS:SourceArn` matches this distribution's ARN, so the bucket is never publicly reachable. Any 403/404 from the origin is rewritten to a styled `/error.html` page returned with a 404 status code.

## 🛠️ Tech Stack
- **Terraform** (>= 1.5) — Infrastructure as Code
- **AWS Provider** (~> 5.0) — S3, CloudFront, IAM policy document
- **HashiCorp Random Provider** (~> 3.6) — globally unique bucket suffix
- **Amazon S3** — private origin bucket (versioning + ownership controls enabled)
- **Amazon CloudFront** — global CDN with Origin Access Control (OAC)
- **HTML / CSS** — polished dark navy + orange (#FF9900) static site

## ✅ Prerequisites
- Terraform `>= 1.5` installed
- AWS CLI configured with valid credentials (`aws configure`)
- An AWS account with permissions for S3, CloudFront, and IAM
- Default region is `ap-south-1` (override via the `aws_region` variable)

## 🚀 How to Deploy
```bash
terraform init
terraform plan
terraform apply
```
After `terraform apply` completes, open the URL printed by the **`cloudfront_domain_name`** output (e.g. `https://dxxxxxxxxxxxxx.cloudfront.net`) in your browser to view the live site. Note: a new CloudFront distribution can take a few minutes to fully deploy across edge locations.

## 🧹 Cleanup
```bash
terraform destroy
```

## 💡 Skills Demonstrated
- Securing S3 origins with CloudFront **Origin Access Control (OAC)** instead of legacy OAI
- Writing least-privilege bucket policies with `AWS:SourceArn` conditions
- Blocking all public S3 access while still serving content globally
- Managing static content as code with `aws_s3_object` and `for_each`
- Configuring CloudFront cache behavior, HTTPS redirection, and custom error responses
- Generating globally unique resource names with the random provider
- Structuring clean, multi-file Terraform with variables and outputs

---
**Author:** Vivek Pandey — DevOps & Cloud Infrastructure Engineer • [GitHub Portfolio](https://github.com/)
