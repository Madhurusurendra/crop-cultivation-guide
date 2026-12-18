# Crop Cultivation Guide – Node.js + Docker + GitHub Actions + ECR + ECS

## Local run
Requirements: Node.js 20+ (Node.js 22 recommended).

```bash
npm start
```
Open http://localhost:3000

## Docker local test
```bash
docker build -t crop-cultivation-guide .
docker run --rm -p 3000:3000 crop-cultivation-guide
```
Open http://localhost:3000

## GitHub Actions → ECR → ECS
The workflow `.github/workflows/deploy.yml` builds an image, pushes it to ECR, then updates an ECS service.

Before enabling the workflow:
1. Create an ECR repository.
2. Create an ECS cluster, Fargate task definition and ECS service.
3. Configure the ECS service networking/load balancer so the app is reachable.
4. Configure GitHub OIDC in AWS and create an IAM role trusted by your GitHub repository.
5. Add GitHub repository secret `AWS_ROLE_TO_ASSUME` with that IAM role ARN.
6. Add GitHub repository variables:
   - `AWS_REGION` (for example `ap-south-1`)
   - `ECR_REPOSITORY` (your ECR repository name)
   - `ECS_CLUSTER` (your ECS cluster name)
   - `ECS_SERVICE` (your ECS service name)
7. Edit `ecs-task-definition.json`: replace `ACCOUNT_ID` in `executionRoleArn` with your AWS account ID. Ensure the role exists and has the standard ECS task execution permissions.
8. Ensure the ECS task security group allows inbound TCP 3000 from the Application Load Balancer security group (recommended), and configure an ALB listener/target group with target type `ip` and container port 3000.
9. Push the project to the `main` branch. GitHub Actions will build, push and deploy.

Do not expose port 3000 directly to the whole internet in production; use an Application Load Balancer and restrict the task security group to ALB traffic.

## Crop data note
Crop durations and agronomic details are indicative examples, not a substitute for local recommendations. Pesticide timing is intentionally presented as scouting and integrated pest management stages, not a fixed spray prescription. Confirm pest identification, product registration, dose and pre-harvest interval with your local Agriculture Officer/KVK and the product label.
