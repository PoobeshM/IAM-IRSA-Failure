#!/bin/bash

echo "===== PutItem ====="

aws dynamodb put-item \
  --table-name customer-data \
  --item '{
    "CustomerId":{"S":"101"},
    "Name":{"S":"Poobesh"}
  }' \
  --region us-east-1

echo
echo "===== GetItem ====="

aws dynamodb get-item \
  --table-name customer-data \
  --key '{
    "CustomerId":{"S":"101"}
  }' \
  --region us-east-1

echo
echo "===== UpdateItem ====="

aws dynamodb update-item \
  --table-name customer-data \
  --key '{
    "CustomerId":{"S":"101"}
  }' \
  --update-expression "SET #n = :v" \
  --expression-attribute-names '{"#n":"Name"}' \
  --expression-attribute-values '{":v":{"S":"Poobesh M"}}' \
  --region us-east-1

echo
echo "===== Verify ====="

aws dynamodb get-item \
  --table-name customer-data \
  --key '{
    "CustomerId":{"S":"101"}
  }' \
  --region us-east-1