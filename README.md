# Homelab GitOps

Declarative configuration of the K3s homelab cluster.

## Stack

- K3s
- Argo CD
- Helm
- Kustomize
- Cilium
- Hubble
- MetalLB

## Repository structure

- bootstrap/ - initial Argo CD installation
- clusters/homelab/projects/ - Argo CD projects
- clusters/homelab/infrastructure/ - cluster infrastructure
- clusters/homelab/applications/ - workloads

## Management

All configuration changes are committed to Git.
Argo CD reconciles the desired cluster state.
Repository access from the cluster is read-only.