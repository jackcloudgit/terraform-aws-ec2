# terraform-aws-ec2

Creates a small EC2 instance and the minimum surrounding networking required to
run it standalone:

- VPC
- Internet Gateway
- Public subnet
- Route table + association
- Security group (SSH + ICMP inbound, all outbound)
- EC2 instance

## Usage

```hcl
module "aws_vm" {
  source  = "app.terraform.io/<YOUR-ORG>/ec2/aws"
  version = "~> 0.1"

  name_prefix  = "demo"
  region       = "us-east-1"
  instance_type = "t2.micro"
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `name_prefix` | Prefix used for naming resources. | `string` | `"demo"` |
| `region` | AWS region. | `string` | `"us-east-1"` |
| `instance_type` | EC2 instance type. | `string` | `"t2.micro"` |
| `ami_id` | Optional custom AMI ID. | `string` | `null` |
| `vpc_cidr` | VPC CIDR block. | `string` | `"10.10.0.0/16"` |
| `subnet_cidr` | Public subnet CIDR block. | `string` | `"10.10.1.0/24"` |
| `tags` | Additional AWS tags. | `map(string)` | `{}` |

## Outputs

| Name | Description |
|------|-------------|
| `instance_id` | EC2 instance ID. |
| `public_ip` | Public IPv4 address. |
| `private_ip` | Private IPv4 address. |
| `vpc_id` | Created VPC ID. |
| `subnet_id` | Created subnet ID. |
