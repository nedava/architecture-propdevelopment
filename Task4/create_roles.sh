#!/bin/bash

kubectl apply -f role_analyst.yaml
kubectl apply -f role_operator.yaml
kubectl apply -f role_product_owner.yaml
kubectl apply -f role_superuser.yaml
