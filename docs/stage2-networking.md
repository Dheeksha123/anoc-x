# Stage 2 - AWS Networking Foundation

## Resources Created

| Resource | Name | Value |
|----------|------|-------|
| VPC | anocx-vpc | 10.0.0.0/16 |
| Public Subnet | anocx-public-subnet | 10.0.1.0/24 |
| Internet Gateway | anocx-igw | Attached |
| Route Table | anocx-public-rt | 0.0.0.0/0 → Internet Gateway |
| Security Group | anocx-server-sg | SSH + Port 9100 |

## Notes

- Built a custom VPC.
- Created a public subnet.
- Attached an Internet Gateway.
- Configured routing.
- Created a Security Group for future EC2 instances.
