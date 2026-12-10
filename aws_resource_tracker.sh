#!/bin/bash

#####################
# Author: Siva Kishore Reddy
# Date: Dec 8, 2026
#
# Version: V1
#
# This Script will report AWS resources usage
#####################
#set -x
# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM Users

#####################

# List of S3 Buckets
#aws s3 ls

# List AWS EC2 Instances
#aws ec2 describe-instances

# List Lambda
#aws lambda list-functions

# List IAM Users
#aws iam list-users

echo "=== S3 Buckets ==="
aws s3 ls

echo
echo "=== EC2 Instances ==="
aws ec2 describe-instances \
  --query "Reservations[].Instances[].[InstanceId,InstanceType,State.Name,PublicIpAddress]" \
  --output table

echo
echo "=== Lambda Functions ==="
aws lambda list-functions \
  --query "Functions[].[FunctionName,Runtime,LastModified]" \
  --output table

echo
echo "=== IAM Users ==="
aws iam list-users \
  --query "Users[].[UserName,CreateDate]" \
  --output table

echo "This line added newly in github"