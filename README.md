# terraform-aws-secure-s3-bucket

A reusable and secure Terraform module to create an AWS S3 bucket with best security practices.

## 🔐 Features

- Block all public access
- Enable server-side encryption (AES256)
- Optional versioning support
- Optional access logging support
- Tag support
- Clean and simple structure for reuse

---

## 📁 Project Structure

```
terraform-aws-secure-s3-bucket/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── README.md
├── LICENSE
└── example/
    └── main.tf
```

---

## 📥 Input Variables

| Name                 | Description                                | Type          | Default | Required |
|----------------------|--------------------------------------------|---------------|---------|----------|
| `bucket_name`        | Name of the S3 bucket                      | `string`      | n/a     | ✅ Yes    |
| `enable_versioning`  | Enable versioning                          | `bool`        | `true`  | ❌ No     |
| `enable_logging`     | Enable access logging                      | `bool`        | `false` | ❌ No     |
| `logging_bucket_name`| Name of the logging bucket (if enabled)    | `string`      | `""`    | ❌ No     |
| `tags`               | Map of tags to assign to the bucket        | `map(string)` | `{}`    | ❌ No     |

---

## 📤 Outputs

| Name         | Description                  |
|--------------|------------------------------|
| `bucket_name` | Name of the created S3 bucket |

---

## 🚀 Usage

You can test this module using the provided example:

```bash
cd example
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

> ✅ Make sure you have AWS credentials configured using `aws configure`.

---

## 🔐 Security

This module applies the following security controls:
- Blocks all public access to the S3 bucket
- Enables server-side encryption using AES256
- Supports optional access logging and versioning

---

## 🌟 Star this repo if you find it useful!

Made with 💻 by a Cloud Security Engineer, for Cloud Security Engineers.

----

## 👨‍💻 Author

[Abdullrahman Wasfi](https://www.linkedin.com/in/abdullrahmanwasfi)

Made with ❤️ using Terraform and AWS

---

## 📄 License

MIT License