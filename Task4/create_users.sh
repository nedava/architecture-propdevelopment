#!/bin/bash

create_user() {
  local username=$1
  local group=$2
  local namespace=${3:-default}

  # Создать приватный ключ
  openssl genrsa -out ${USERNAME}.key 2048

  # Создать CSR
  openssl req -new -key ${USERNAME}.key -out ${USERNAME}.csr -subj "/CN=${USERNAME}/O=${GROUP}"

  # Подписать сертификат (нужны права администратора)
  sudo openssl x509 -req -in ${USERNAME}.csr \
    -CA /etc/kubernetes/pki/ca.crt \
    -CAkey /etc/kubernetes/pki/ca.key \
    -CAcreateserial -out ${USERNAME}.crt -days 365

  # Добавить пользователя в kubeconfig
  kubectl config set-credentials ${USERNAME} \
    --client-certificate=${USERNAME}.crt \
    --client-key=${USERNAME}.key

  # Создать контекст
  kubectl config set-context ${USERNAME}-context \
    --cluster='prop-development' \
    --namespace=${NAMESPACE} \
    --user=${USERNAME}
}

USERNAME="superuser"
GROUP="superusers"
NAMESPACE="default"

create_user "$USERNAME" "$GROUP" "$NAMESPACE" || exit 1

USERNAME="operator"
GROUP="operators"
NAMESPACE="default"

create_user "$USERNAME" "$GROUP" "$NAMESPACE" || exit 1

USERNAME="developer"
GROUP="operators"
NAMESPACE="default"

create_user "$USERNAME" "$GROUP" "$NAMESPACE" || exit 1

USERNAME="analyst"
GROUP="analysts"
NAMESPACE="default"

create_user "$USERNAME" "$GROUP" "$NAMESPACE" || exit 1

USERNAME="smart_home_product_owner"
GROUP="product_owners"
NAMESPACE="smart-home"

create_user "$USERNAME" "$GROUP" "$NAMESPACE" || exit 1
