#!/bin/bash
set -e
echo "Deploying application..."
aws s3 sync ./dist s3://my-app-bucket
aws cloudfront create-invalidation --distribution-id XXXXX --paths "/*"
echo "Deploy complete."
