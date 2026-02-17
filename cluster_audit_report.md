# Kubernetes Cluster Health Audit Report

Generated on: Fri Feb 13 15:17:29 EST 2026

## Summary

- Pods without resource limits
- Containers running as root
- Images using :latest tag
- PVCs near capacity
- Expired or soon-expiring TLS certificates
- Pods in CrashLoopBackOff with last error

---
## Pods Without Resource Limits
\n## Containers Running as Root
Namespace: kube-system, Pod: coredns-7d764666f9-ksg7w
Namespace: kube-system, Pod: coredns-7d764666f9-l4qd9
Namespace: kube-system, Pod: etcd-test-cluster-control-plane
Namespace: kube-system, Pod: kindnet-nlxgc
Namespace: kube-system, Pod: kube-apiserver-test-cluster-control-plane
Namespace: kube-system, Pod: kube-controller-manager-test-cluster-control-plane
Namespace: kube-system, Pod: kube-proxy-b62tp
Namespace: kube-system, Pod: kube-scheduler-test-cluster-control-plane
Namespace: local-path-storage, Pod: local-path-provisioner-67b8995b4b-n56x8
Namespace: testing, Pod: nginx-webserver
\n## Images Using :latest Tag
\n## PVCs Near Capacity
\n## Expired or Soon-Expiring TLS Certificates
\n## Pods in CrashLoopBackOff with Last Error
