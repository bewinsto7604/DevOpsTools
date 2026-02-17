#!/bin/bash

# Cluster Health Check / Audit Script
# This script scans a Kubernetes cluster and reports on various health and security issues.

# Output file
OUTPUT_FILE="cluster_audit_report.md"

# Initialize the report
cat <<EOF > $OUTPUT_FILE
# Kubernetes Cluster Health Audit Report

Generated on: $(date)

## Summary

- Pods without resource limits
- Containers running as root
- Images using :latest tag
- PVCs near capacity
- Expired or soon-expiring TLS certificates
- Pods in CrashLoopBackOff with last error

---
EOF

# Check for pods without resource limits
echo "## Pods Without Resource Limits" >> $OUTPUT_FILE
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.containers[] | has("resources") | not) | "Namespace: \(.metadata.namespace), Pod: \(.metadata.name)"' >> $OUTPUT_FILE

# Check for containers running as root
echo "\n## Containers Running as Root" >> $OUTPUT_FILE
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.containers[] | .securityContext.runAsNonRoot != true) | "Namespace: \(.metadata.namespace), Pod: \(.metadata.name)"' >> $OUTPUT_FILE

# Check for images using :latest tag
echo "\n## Images Using :latest Tag" >> $OUTPUT_FILE
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.containers[] | .image | contains(":latest")) | "Namespace: \(.metadata.namespace), Pod: \(.metadata.name), Image: \(.spec.containers[].image)"' >> $OUTPUT_FILE

# Check for PVCs near capacity
echo "\n## PVCs Near Capacity" >> $OUTPUT_FILE
kubectl get pvc --all-namespaces -o json | jq -r '.items[] | select((.status.capacity.storage | tonumber) - (.status.used.storage | tonumber) < 100) | "Namespace: \(.metadata.namespace), PVC: \(.metadata.name), Capacity: \(.status.capacity.storage), Used: \(.status.used.storage)"' >> $OUTPUT_FILE

# Check for expired or soon-expiring TLS certificates
echo "\n## Expired or Soon-Expiring TLS Certificates" >> $OUTPUT_FILE
kubectl get secrets --all-namespaces -o json | jq -r '.items[] | select(.type == "kubernetes.io/tls") | .data."tls.crt" | @base64d' | \
while read -r CERT; do
    if [[ -n "$CERT" ]]; then
        echo "$CERT" | openssl x509 -noout -dates >> $OUTPUT_FILE 2>/dev/null || echo "Invalid certificate found" >> $OUTPUT_FILE
    else
        echo "No valid certificates found" >> $OUTPUT_FILE
    fi
done

# Check for pods in CrashLoopBackOff with last error
echo "\n## Pods in CrashLoopBackOff with Last Error" >> $OUTPUT_FILE
kubectl get pods --all-namespaces | grep CrashLoopBackOff | awk '{print "Namespace: "$1", Pod: "$2}' >> $OUTPUT_FILE

# Notify user
echo "Cluster audit completed. Report saved to $OUTPUT_FILE."
