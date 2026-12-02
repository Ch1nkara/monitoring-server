# Kubernetes

## Layout

- `charts/` - Helm charts for the workload
- `argocd/` - Argo CD `Application` pointing at the charts

## Deploy

1. Connect kubectl to the cluster.
2. Apply the bootstrap application once so that argocd monitor argocd/:

   ```sh
   kubectl apply -f kubernetes/bootstrap/root-app.yaml
   ```

3. Wait for Argo CD to sync the child apps.
4. Verify:

   ```sh
   kubectl get application -n argocd
   kubectl get pods -n reverse-proxy
   kubectl get svc -n reverse-proxy
   ```

## Access

- Open `https://monitoring.pers0nal.work/`
- reverse-proxy runs on the node network with `hostNetwork`, terminates TLS with Let's Encrypt, and forwards to Grafana through Coraza WAF

## Delete

- Delete `kubernetes/argocd/nginx-app.yaml` from Git and push; that manifest now owns the reverse-proxy app.
- Argo CD prunes the `reverse-proxy` Application, and the finalizer deletes the managed workload.
