k3d registry create local-registry --port 5000

k3d cluster create local --registry-use k3d-local-registry:5000 --port "8080:80@loadbalancer" --port "8443:443@loadbalancer" --k3s-arg "--disable=traefik@server:0" --k3s-arg "--kube-apiserver-arg=feature-gates=GatewayAPI=true@server:0"

kustomize build ../../base/gateway-api | kubectl.exe create -f -
kustomize build ../../base/envoy-gateway | kubectl.exe create -f -