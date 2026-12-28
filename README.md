# AWS Website Deployment

A portfolio page stored in a private S3 bucket and served by Nginx on EC2.

## Cloud fundamentals
- *EC2:* virtual server.
- *S3:* file storage in buckets.
- *IAM:* controls permissions; a role gives EC2 temporary access.
- *Security group:* firewall for the instance; only HTTP (80) is allowed.

## Steps
1. Upload index.html to a private S3 bucket.
2. Create an IAM role using iam-policy.json.
3. Launch Amazon Linux 2023 with the role and user-data.sh.
4. Open http://<public-ip>.

## Safety and cost
No access keys are committed. Set a budget alert and delete all resources after testing.
