#!/bin/bash

kubectl apply -f rolebinding_analyst.yaml
kubectl apply -f rolebinding_operator.yaml
kubectl apply -f rolebinding_product_owner.yaml
kubectl apply -f rolebinding_superuser.yaml
