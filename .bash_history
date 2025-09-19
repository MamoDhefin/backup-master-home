ip a
cd /etc/netplan/
ls
sudo nano 50-cloud-init.yaml 
clear
sudo apt update
sudo apt install -y openssh-server
systemctl enable ssh
systemctl start ssh
systemctl status ssh
ip a
clear
cd /etc/netplan/
ls
ping google.com
sudo nano /etc/netplan/50-cloud-init.yaml
sudo netplan apply
sudo nano /etc/netplan/50-cloud-init.yaml
sudo netplan apply
ip addr show
ip route | grep default
cat /etc/resolv.conf
sudo nano /etc/netplan/50-cloud-init.yaml
sudo netplan apply
ping google.com
resolvectl status
ip a
ip route
cd /etc/netplan/
ls
sudo nano 50-cloud-init.yaml 
clear
sudo netplan apply
clear
ip a
ping 192.168.100.10
ping 192.168.100.20
ping 192.168.100.30
ping 192.168.100.31
ping 192.168.100.40
ping 192.168.100.50
ping 192.168.100.51
ip a
ping google.com
ping github.com
sudo apt update && sudo apt upgrade -y
sudo swapoff -a
sudo sed -i '/ swap / s/^/#/' /etc/fstab
free -h
sudo apt install -y containerd
reboot
ip a
ls /etc/netplan/
sudo nano /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
sudo mv /etc/netplan/50-cloud-init.yaml /etc/netplan/50-cloud-init.yaml.bak
sudo update-initramfs -u
sudo netplan apply
ip a
cd /etc/netplan/
ls
sudo mv /etc/netplan/50-cloud-init.yaml /etc/netplan/50-cloud-init.yaml.bak
sudo mv /etc/netplan/50-cloud-init.yaml.bak /etc/netplan/50-cloud-init.yaml
ls
sudo nano 50-cloud-init.yaml 
sudo netplan apply
ip a
sudo reboot
clear
sudo apt install -y containerd
cd /etc/
ls
sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml > /dev/null
sudo sed -i 's/SystemdCgroup = false/SystemdCgroup = true/' /etc/containerd/config.toml
sudo systemctl restart containerd
sudo systemctl enable containerd
sudo apt install -y docker.io
history
sudo systemctl enable docker --now
VERSION=$(curl -s https://api.github.com/repos/Mirantis/cri-dockerd/releases/latest | grep tag_name | cut -d '"' -f 4)
wget https://github.com/Mirantis/cri-dockerd/releases/download/${VERSION}/cri-dockerd-${VERSION#v}.amd64.tgz
tar xvf cri-dockerd-*.amd64.tgz
sudo mv cri-dockerd/cri-dockerd /usr/local/bin/
cd ~
wget https://github.com/Mirantis/cri-dockerd/releases/download/${VERSION}/cri-dockerd-${VERSION#v}.amd64.tgz
tar xvf cri-dockerd-${VERSION#v}.amd64.tgz
sudo mv cri-dockerd/cri-dockerd /usr/local/bin/
sudo wget https://raw.githubusercontent.com/Mirantis/cri-dockerd/master/packaging/systemd/cri-docker.service -O /etc/systemd/system/cri-docker.service
sudo nano /etc/systemd/system/cri-docker.service
sudo systemctl daemon-reload
sudo systemctl enable cri-docker.service
sudo systemctl enable --now cri-docker.socket
cd /etc/systemd/system
sudo wget https://raw.githubusercontent.com/Mirantis/cri-dockerd/master/packaging/systemd/cri-docker.socket
sudo systemctl daemon-reload
systemctl status cri-docker.socket
systemctl status cri-docker
sudo systemctl start cri-docker.socket
sudo systemctl start cri-docker
systemctl status cri-docker.socket
systemctl status cri-docker
sudo apt-get update
sudo apt-get install -y conntrack
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl
sudo curl -fsSLo /usr/share/keyrings/kubernetes-archive-keyring.gpg https://packages.cloud.google.com/apt/doc/apt-key.gpg
echo "deb [signed-by=/usr/share/keyrings/kubernetes-archive-keyring.gpg] https://apt.kubernetes.io/ kubernetes-xenial main" | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gnupg lsb-release software-properties-common
curl -fsSL https://get.docker.com | sudo sh
docker --version
systemctl status docker
docker info | grep -i cgroup
sudo docker info | grep -i cgroup
sudo apt-get install -y apt-transport-https ca-certificates curl
sudo curl -fsSLo /usr/share/keyrings/kubernetes-archive-keyring.gpg   https://packages.cloud.google.com/apt/doc/apt-key.gpg
echo "deb [signed-by=/usr/share/keyrings/kubernetes-archive-keyring.gpg] \
https://apt.kubernetes.io/ kubernetes-xenial main" | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo rm /etc/apt/sources.list.d/kubernetes.list
sudo mkdir -p /etc/apt/keyrings
echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.34/deb/ /"   | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo chmod 644 /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.34/deb/Release.key   | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
sudo chmod 644 /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.34/deb/ /"   | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo chmod 644 /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet kubeadm kubectl conntrack
sudo apt-mark hold kubelet kubeadm kubectl
kubeadm init
sudo kubeadm init
sudo kubeadm init   --pod-network-cidr=10.244.0.0/16   --cri-socket unix:///var/run/containerd/containerd.sock
sudo swapoff -a
free -h
sudo nano /etc/fstab
containerd config default | sudo tee /etc/containerd/config.toml
sudo nano /etc/containerd/config.toml
sudo systemctl restart containerd
sudo kubeadm reset -f
sudo systemctl stop cri-docker cri-docker.socket
sudo rm -f /var/run/cri-dockerd.sock
sudo kubeadm reset -f --cri-socket unix:///var/run/containerd/containerd.sock
sudo kubeadm init   --pod-network-cidr=10.244.0.0/16   --cri-socket unix:///var/run/containerd/containerd.sock
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
kubectl get nodes
sudo kubectl get nodes
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
kubectl get nodes
kubectl apply -f https://raw.githubusercontent.com/flannel-io/flannel/master/Documentation/kube-flannel.yml
kubectl get pods -n kube-flannel
kubectl get nodes
kubectl get pods -n kube-flannel
kubectl apply -f https://raw.githubusercontent.com/flannel-io/flannel/master/Documentation/kube-flannel.yml
kubectl get pods -n kube-flannel -o wide
kubectl get ds -n kube-flannel
kubectl get cm -n kube-flannel
kubectl describe pod -n kube-flannel kube-flannel-ds-ls74d
kubectl get pods -n kube-system
sudo systemctl status kubelet --no-pager -l
sudo crictl ps -a | grep kube
sudo crictl logs 6bbd4042e89ed | head -n 50
clear
sudo mkdir -p /etc/kubernetes/pki/backup-$(date +%F)
sudo cp -r /etc/kubernetes/pki/* /etc/kubernetes/pki/backup-$(date +%F)/
sudo mkdir -p /root/backup-pki-$(date +%F)
sudo cp -r /etc/kubernetes/pki/* /root/backup-pki-$(date +%F)/
sudo kubeadm certs renew all
sudo systemctl restart kubelet
sudo docker ps | grep kube-apiserver
sudo crictl ps | grep kube-apiserver
sudo crictl ps | grep kube-
kubectl get nodes
kubectl get pods -n kube-system -o wide
kubectl get pods -n kube-system -o wide -w
sudo systemctl status kubelet
sudo systemctl status containerd
kubectl get pods -n kube-system -o wide
sudo systemctl stop kubelet
sudo kubeadm reset -f
sudo rm -rf /etc/cni/net.d
sudo systemctl stop containerd
sudo systemctl stop docker
sudo apt-get update
sudo kubeadm init --pod-network-cidr=10.244.0.0/16
sudo apt-get update
sudo mkdir -p /etc/containerd
sudo systemctl restart containerd
ls -l /var/run/containerd/containerd.sock
sudo systemctl status containerd
sudo kubeadm init --pod-network-cidr=10.244.0.0/16
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
kubectl apply -f https://raw.githubusercontent.com/flannel-io/flannel/master/Documentation/kube-flannel.yml
kubectl get pods -n kube-system -o wide -w
sudo systemctl status containerd
clear
kubectl version --client
sudo rm -rf /etc/cni/net.d
ip a
nc 127.0.0.1 6443 -zv -w 2
kubectl apply -f https://raw.githubusercontent.com/flannel-io/flannel/master/Documentation/kube-flannel.yml
kubectl get pods -n kube-system -o wide -w
sudo systemctl status containerd
sudo rm -rf /etc/cni/net.d
kubectl apply -f https://raw.githubusercontent.com/flannel-io/flannel/master/Documentation/kube-flannel.yml
clear
sudo rm -rf /etc/cni/net.d
sudo ip link delete cni0 || true
cd
kubectl apply -f https://raw.githubusercontent.com/flannel-io/flannel/master/Documentation/kube-flannel.yml
sudo cat /etc/kubernetes/manifests/kube-apiserver.yaml | grep bind-address
sudo nano /etc/kubernetes/manifests/kube-apiserver.yaml
kubectl get pods -n kube-system -o wide
kubectl get nodes
sudo nano /etc/kubernetes/manifests/kube-apiserver.yaml
kubectl get pods -n kube-system -o wide
kubectl get nodes
kubectl get pods -n kube-system -o wide
sudo systemctl stop kubelet
sudo systemctl stop containerd
sudo kubeadm reset -f
sudo rm -rf ~/.kube
sudo rm -rf /etc/kubernetes
sudo rm -rf /var/lib/etcd
sudo rm -rf /var/lib/cni/
sudo rm -rf /etc/cni/net.d
sudo ip link delete cni0 || true
sudo ip link delete flannel.1 || true
sudo ip link delete kube-bridge || true
ip a
sudo systemctl stop containerd
sudo rm -rf /var/lib/containerd
sudo systemctl start containerd
sudo systemctl stop docker
sudo apt-get purge docker-ce docker-ce-cli containerd.io -y
sudo rm -rf /var/lib/docker /var/lib/containerd
sudo systemctl start docker
sudo apt-get purge kubeadm kubectl kubelet kubernetes-cni kube* -y
sudo apt-get autoremove -y
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl
sudo curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg | sudo gpg --dearmor -o /usr/share/keyrings/kubernetes-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/kubernetes-archive-keyring.gpg] https://apt.kubernetes.io/ kubernetes-xenial main" | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.32/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.32/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet kubeadm kubectl
sudo apt-mark hold kubelet kubeadm kubectl
sudo systemctl enable --now kubelet
uname -r
kubectl get pods -n kube-system -o wide -w
clear
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo kubeadm init --pod-network-cidr=10.244.0.0/16
sudo systemctl stop containerd
sudo rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs
sudo rm -rf /var/lib/containerd/containerd/io.containerd.content.v1.content
sudo rm -rf /var/lib/containerd/containerd/io.containerd.metadata.v1.bolt
sudo systemctl start containerd
sudo systemctl enable containerd
sudo systemctl status containerd
sudo ctr image pull registry.k8s.io/kube-apiserver:v1.33.0
sudo ctr images ls
sudo kubeadm init --pod-network-cidr=10.244.0.0/16
sudo kubeadm init --kubernetes-version=v1.33.0 --pod-network-cidr=10.244.0.0/16
clear
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
kubectl get nodes
kubectl get pods -n kube-system
kubectl apply -f https://raw.githubusercontent.com/flannel-io/flannel/master/Documentation/kube-flannel.yml
kubectl get pods -n kube-system -o wide -w
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
kubectl get nodes
kubectl get pods -n kube-system -o wide -w
sudo kubeadm reset -f
ping goolge.com
clear
sudo apt update && sudo apt upgrade -y
sudo apt install -y apt-transport-https curl
sudo swapoff -a
docker --version
ip a
docker --version
sudo systemctl status docker
sudo swapoff -a
sudo kubeadm init --apiserver-advertise-address=192.168.217.130 --pod-network-cidr=10.244.0.0/16
sudo kubeadm init   --apiserver-advertise-address=192.168.217.130   --pod-network-cidr=10.244.0.0/16   --cri-socket unix:///var/run/cri-dockerd.sock
sudo kubeadm reset -f
sudo kubeadm reset -f --cri-socket unix:///var/run/cri-dockerd.sock
sudo kubeadm init   --apiserver-advertise-address=192.168.217.130   --pod-network-cidr=10.244.0.0/16   --cri-socket unix:///var/run/cri-dockerd.sock
mkclear
kubectl logs -f job/awx-demo-migration -n awx
kubectl get jobs -n awx
kubectl logs -f job/awx-demo-migration-24.6.1 -n awx
kubectl get jobs -n awx
kubectl get svc -n awx
kubectl get secret awx-demo-admin-password -n awx -o jsonpath="{.data.password}" | base64 --decode; echo
clear
kubectl get jobs -n awx
kubectl get svc -n awx
clear
kubectl get jobs -n awx
kubectl get svc -n awx
clear
kubectl get jobs -n awx

kubectl get secret awx-demo-admin-password -n awx -o jsonpath="{.data.password}" | base64 --decode; echo
clear
kubectl get jobs -n awx
kubectl get svc -n awx
kubectl get secret awx-demo-admin-password -n awx -o jsonpath="{.data.password}" | base64 --decode; echo
kubectl logs -f job/awx-demo-migration-24.6.1 -n awx
clear
kubectl get pods -n kube-system
kubectl get pods -n kube-system | grep flannel
kubectl config view --minify -o jsonpath='{.contexts[0].context.user}{"\n"}'
kubectl get clusterrolebinding | grep kubernetes-admin
kubectl create clusterrolebinding kubernetes-admin   --clusterrole=cluster-admin   --user=kubernetes-admin
kubectl get pods -n kube-system
kubectl logs -n kube-system coredns-66bc5c9577-n9f6t
kubectl get pods -n kube-flannel -o wide
kubectl logs -n kube-flannel kube-flannel-ds-nd27z
ls -l /etc/cni/net.d/
sudo ls -l /etc/cni/net.d/
lsmod | grep br_netfilter
sudo modprobe br_netfilter
echo "net.bridge.bridge-nf-call-iptables=1" | sudo tee -a /etc/sysctl.conf
echo "net.ipv4.ip_forward=1" | sudo tee -a /etc/sysctl.conf
sudo sysctl -p
kubectl logs -n kube-flannel kube-flannel-ds-nd27z
echo "br_netfilter" | sudo tee /etc/modules-load.d/br_netfilter.conf
cat <<EOF | sudo tee /etc/sysctl.d/99-kubernetes-cri.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward                 = 1
EOF

sudo sysctl --system
kubectl delete pod -n kube-flannel -l app=flannel
kubectl get pods -n kube-flannel -o wide
kubectl get pods -n kube-system
echo "br_netfilter" | sudo tee /etc/modules-load.d/br_netfilter.conf
cat <<EOF | sudo tee /etc/sysctl.d/99-kubernetes-cri.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward                 = 1
EOF

sudo sysctl --system
lsmod | grep br_netfilter
sysctl net.bridge.bridge-nf-call-iptables
sysctl net.ipv4.ip_forward
kubeadm token create --print-join-command
kubectl get nodes
kubectl get pods -n kube-flannel -o wide
kubectl describe node worker
kubectl label node worker node-role.kubernetes.io/worker=worker
kubectl run nginx --image=nginx --restart=Never
kubectl get pods -o wide
kubectl expose pod nginx --port=80 --name=nginx-service
kubectl get svc nginx-service
kubectl delete svc nginx-service
clear
kubectl create ns awx
kubectl apply -f https://github.com/ansible/awx-operator/releases/download/<versi>/awx-operator.yml -n awx
sudo kubectl apply -f https://github.com/ansible/awx-operator/releases/download/<versi>/awx-operator.yml -n awx
kubectl apply -f https://github.com/ansible/awx-operator/releases/download/2.19.1/awx-operator.yml -n awx
kubectl create namespace awx
cat <<EOF > awx-kustomization.yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - https://github.com/ansible/awx-operator/config/default?ref=2.19.1

images:
  - name: quay.io/ansible/awx-operator
    newTag: 2.19.1

namespace: awx
EOF

helm repo add awx-operator https://ansible-community.github.io/awx-operator-helm/
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
helm version
helm repo add awx-operator https://ansible-community.github.io/awx-operator-helm/
helm repo update
helm install awx-operator awx-operator/awx-operator -n awx
kubectl get pods -n awx
kubectl get pods -n awx -w
clear
kubectl create namespace metallb-system
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.14.5/config/manifests/metallb-native.yaml
kubectl get pods -n metallb-system
kubectl get pods -n metallb-system -w
kubectl describe pod -n metallb-system controller-859c589d76-b8hbx
kubectl get pods -n metallb-system -w
cat <<EOF | kubectl apply -f -
apiVersion: metallb.io/v1beta1
kind: IPAddressPool
metadata:
  name: default-addresspool
  namespace: metallb-system
spec:
  addresses:
  - 192.168.217.240-192.168.217.250
---
apiVersion: metallb.io/v1beta1
kind: L2Advertisement
metadata:
  name: default-l2adv
  namespace: metallb-system
spec:
  ipAddressPools:
  - default-addresspool
EOF

kubectl expose pod nginx --port=80 --name=nginx-lb --type=LoadBalancer
kubectl get svc nginx-lb -o wide
cat <<EOF | kubectl apply -f -
apiVersion: awx.ansible.com/v1beta1
kind: AWX
metadata:
  name: awx-demo
  namespace: awx
spec:
  service_type: LoadBalancer
  ingress_type: none
  postgres_storage_class: ""
  postgres_storage_requirements:
    requests:
      storage: 1Gi
EOF

kubectl get pods -n awx -w
kubectl get svc -n awx
kubectl get secret awx-demo-admin-password -n awx -o jsonpath="{.data.password}" | base64 --decode
kubectl get svc -n awx
kubectl get pods -n awx
kubectl get pvc -n awx
kubectl describe pvc -n awx
kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-provisioner/master/deploy/local-path-storage.yaml
kubectl patch storageclass local-path -p '{"metadata": {"annotations":{"storageclass.kubernetes.io/is-default-class":"true"}}}'
kubectl get storageclass
kubectl delete awx awx-demo -n awx
cat <<EOF | kubectl apply -f -
apiVersion: awx.ansible.com/v1beta1
kind: AWX
metadata:
  name: awx-demo
  namespace: awx
spec:
  service_type: LoadBalancer
  ingress_type: none
EOF

kubectl get pods -n awx -w
kubectl get pods -n awx
kubectl get pods -n awx -w
cat <<EOF | kubectl apply -f -
apiVersion: awx.ansible.com/v1beta1
kind: AWX
metadata:
  name: awx-demo
  namespace: awx
spec:
  service_type: LoadBalancer
  ingress_type: none
EOF

kubectl get pods -n awx -w
kubectl patch pvc postgres-15-awx-demo-postgres-15-0 -n awx   -p '{"spec":{"storageClassName":"local-path"}}'
kubectl get pvc -n awx
kubectl get pods -n awx -w
kubectl delete pvc postgres-15-awx-demo-postgres-15-0 -n awx
kubectl patch storageclass local-path -p '{"metadata": {"annotations":{"storageclass.kubernetes.io/is-default-class":"true"}}}'
kubectl get storageclass
kubectl get pvc -n awx
kubectl get pods -n awx -w
kubectl describe pod awx-demo-postgres-15-0 -n awx
kubectl logs -f awx-demo-postgres-15-0 -n awx
kubectl get pods -n awx -w
kubectl get pods -n awx
clear
curl -k https://127.0.0.1:8443
clear
ip a
clear
tailscale ip -4
kubectl -n kubernetes-dashboard get svc
kubectl -n kubernetes-dashboard patch svc kubernetes-dashboard   -p '{"spec": {"type": "LoadBalancer"}}'
kubectl -n kubernetes-dashboard get svc
kubectl -n kubernetes-dashboard edit svc kubernetes-dashboard
sudo systemctl enable tailscaled
sudo systemctl start tailscaled
sudo tailscale up
tailscale status
sudo tailscale up --authkey tskey-auth-kio9E2M2t911CNTRL-Axu4MucPuHfNYAfJZLAQHfz6GPtJuc4tW --accept-routes --accept-dns
tailscale status
tailscale ip -4
history
kubectl get secret awx-demo-admin-password -n awx -o jsonpath="{.data.password}" | base64 --decode
clear
kubectl apply -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.8.0/aio/deploy/recommended.yaml
ping google.com
kubectl apply -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.7.0/aio/deploy/recommended.yaml
kubectl create serviceaccount dashboard-admin-sa -n kubernetes-dashboard
kubectl create clusterrolebinding dashboard-admin-sa   --clusterrole=cluster-admin   --serviceaccount=kubernetes-dashboard:dashboard-admin-sa
kubectl -n kubernetes-dashboard edit service kubernetes-dashboard
clear
history
clear
kubectl -n kubernetes-dashboard get svc
export KUBE_EDITOR="nano"
kubectl -n kubernetes-dashboard edit service kubernetes-dashboard
echo 'export KUBE_EDITOR="nano"' >> ~/.bashrc
source ~/.bashrc
kubectl -n kubernetes-dashboard get service kubernetes-dashboard
kubectl -n kubernetes-dashboard edit service kubernetes-dashboard
kubectl -n kubernetes-dashboard get svc
sudo ufw status
sudo ufw allow 443/tcp
kubectl -n kubernetes-dashboard get pods
kubectl -n kubernetes-dashboard port-forward svc/kubernetes-dashboard 8443:443
master@master:~$ kubectl -n kubernetes-dashboard get svc
NAME                        TYPE           CLUSTER-IP      EXTERNAL-IP       PORT(S)         AGE
dashboard-metrics-scraper   ClusterIP      10.108.160.95   <none>            8000/TCP        14m
kubernetes-dashboard        LoadBalancer   10.98.115.171   192.168.217.242   443:31429/TCP   14m
master@master:~$ sudo ufw status
[sudo] password for master:
Status: inactive
master@master:~$ sudo ufw allow 443/tcp
Rules updated
Rules updated (v6)
master@master:~$ kubectl -n kubernetes-dashboard get pods
NAME                                         READY   STATUS    RESTARTS   AGE
kubectl get configmap -n metallb-system
mkdir -p ~/k8s
cd ~/k8s
nano metallb-dashboard.yaml
kubectl apply -f metallb-dashboard.yaml
nano metallb-dashboard.yaml
kubectl apply -f metallb-dashboard.yaml
nano metallb-dashboard.yaml
clear
history
kubectl apply -f metallb-dashboard.yaml
kubectl -n metallb-system get ippools
kubectl -n metallb-system describe ippools
kubectl -n metallb-system get ipaddresspool
kubectl -n kubernetes-dashboard edit svc kubernetes-dashboard
clear
kubectl -n kubernetes-dashboard get svc
ls
nano metallb-dashboard.yaml 
kubectl apply -f metallb-dashboard.yaml 
mv ~/k8s/metallb-dashboard.yaml ~/k8s/kubernetes-dashboard-lb.yaml
kubectl apply -f ~/k8s/kubernetes-dashboard-lb.yaml
kubectl -n kubernetes-dashboard get svc
kubectl -n kubernetes-dashboard patch svc kubernetes-dashboard -p '{"spec": {"type": "NodePort"}}'
kubectl -n kubernetes-dashboard get svc
kubectl -n kubernetes-dashboard port-forward svc/kubernetes-dashboard 8443:443
sudo ufw disable
ip a
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
tailscale ip -4
kubectl -n kubernetes-dashboard get svc
sudo ufw allow 443/tcp
kubectl -n kubernetes-dashboard create sa admin-user
kubectl create clusterrolebinding admin-user   --clusterrole=cluster-admin   --serviceaccount=kubernetes-dashboard:admin-user
kubectl -n kubernetes-dashboard get secret   $(kubectl -n kubernetes-dashboard get sa admin-user -o jsonpath="{.secrets[0].name}")   -o go-template="{{.data.token | base64decode}}"
clear
kubectl -n kubernetes-dashboard create token admin-user
ping google.com
kubectl config view --raw > admin.kubeconfig
scp user@<VM_Tailscale_IP>:/home/master/k8s/admin.kubeconfig C:\Users\L13yoga\Downloads\
scp master@192.168.217:/home/master/k8s/admin.kubeconfig C:\Users\L13yoga\Downloads\
ping 100.94.200.88
scp master@100.94.200.88:/home/master/k8s/admin.kubeconfig C:\Users\L13yoga\Downloads\
kubectl -n kubernetes-dashboard get svc
kubectl -n kubernetes-dashboard create sa admin-user
kubectl create clusterrolebinding admin-user-binding   --clusterrole=cluster-admin   --serviceaccount=kubernetes-dashboard:admin-user
kubectl -n kubernetes-dashboard get secret   $(kubectl -n kubernetes-dashboard get sa admin-user -o jsonpath="{.secrets[0].name}")   -o go-template="{{.data.token | base64decode}}"
kubectl -n kubernetes-dashboard delete sa admin-user
kubectl -n kubernetes-dashboard create sa admin-user
kubectl create clusterrolebinding admin-user-binding   --clusterrole=cluster-admin   --serviceaccount=kubernetes-dashboard:admin-user
kubectl delete clusterrolebinding admin-user-binding
kubectl create clusterrolebinding admin-user-binding   --clusterrole=cluster-admin   --serviceaccount=kubernetes-dashboard:admin-user
kubectl -n kubernetes-dashboard create token admin-user
sudo apt update
sudo sed -i 's|http://security.ubuntu.com/ubuntu|http://id.archive.ubuntu.com/ubuntu|g' /etc/apt/sources.list
sudo apt update
sudo apt install -y software-properties-common python3 python3-pip
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install -y ansible
ls
nano velero-values.yaml
helm install velero vmware-tanzu/velero -n velero -f velero-values.yaml
cat <<EOF > cloud-credentials
[default]
aws_access_key_id=minio
aws_secret_access_key=minio123
EOF

helm install velero vmware-tanzu/velero -n velero   --set-file credentials.secretContents.cloud=cloud-credentials   --set configuration.backupStorageLocation[0].name=minio   --set configuration.backupStorageLocation[0].bucket=velero   --set configuration.backupStorageLocation[0].provider=aws   --set configuration.backupStorageLocation[0].config.region=minio   --set configuration.backupStorageLocation[0].config.s3ForcePathStyle=true   --set configuration.backupStorageLocation[0].config.s3Url=http://minio.velero.svc:9000   --set snapshotsEnabled=false
helm upgrade velero vmware-tanzu/velero -n velero   --set-file credentials.secretContents.cloud=cloud-credentials   --set configuration.backupStorageLocation[0].name=minio   --set configuration.backupStorageLocation[0].bucket=velero   --set configuration.backupStorageLocation[0].provider=aws   --set configuration.backupStorageLocation[0].config.region=minio   --set configuration.backupStorageLocation[0].config.s3ForcePathStyle=true   --set configuration.backupStorageLocation[0].config.s3Url=http://minio.velero.svc:9000   --set snapshotsEnabled=false
ssh worker@192.168.217.131
exit
ping 192.168.217.244
kubectl port-forward svc/minio-console -n velero 9002:9001
kubectl edit svc minio-console -n velero
nano /etc/systemd/system/minio-portforward.service
sudo /etc/systemd/system/minio-portforward.service
sudo nano /etc/systemd/system/minio-portforward.service
sudo systemctl daemon-reload
sudo systemctl enable minio-portforward
sudo systemctl start minio-portforward
sudo nano /etc/systemd/system/minio-portforward.service
sudo systemctl daemon-reload
sudo systemctl enable minio-portforward
sudo systemctl start minio-portforward
sudo systemctl daemon-reload
sudo systemctl enable minio-portforward
sudo systemctl start minio-portforward
sudo systemctl status minio-portforward
sudo nano /etc/systemd/system/minio-portforward.service
which kubectl
sudo systemctl daemon-reload
sudo systemctl restart minio-portforward
sudo systemctl status minio-portforward
kubectl get pods -n velero
sudo nano /etc/systemd/system/minio-portforward.service
sudo systemctl daemon-reload
sudo systemctl restart minio-portforward
sudo systemctl status minio-portforward
journalctl -u minio-portforward -f
ngrok http 9002
ansible --version
ansible all -m ping -i hosts
nano ~/hosts
ansible all -m ping -i ~/hosts
ssh worker@192.168.217.121
ssh worker@192.168.217.131
history
ansible all -m ping -i ~/hosts
ssh worker@192.168.217.131
ssh-keygen -t rsa -b 4096
ssh-copy-id worker@192.168.217.131
ansible all -m ping -i ~/hosts
nano ~/hosts
ansible all -m ping -i ~/hosts
cat ~/.ssh/id_rsa
clear
sa
history
ansible --version
kubectl create namespace velero
kubectl -n velero create deployment minio --image=minio/minio --   server /data --console-address ":9001"
kubectl -n velero expose deployment minio --type=ClusterIP --port=9000
kubectl -n velero expose deployment minio --type=NodePort --port=9001 --name=minio-console
kubectl -n velero create secret generic cloud-credentials   --from-literal=aws_access_key_id=minio   --from-literal=aws_secret_access_key=minio123
helm repo add vmware-tanzu https://vmware-tanzu.github.io/helm-charts
helm repo update
helm install velero vmware-tanzu/velero -n velero   --set configuration.provider=aws   --set-file credentials.secretContents.cloud=<(echo -e "[default]\naws_access_key_id=minio\naws_secret_access_key=minio123")   --set configuration.backupStorageLocation.name=minio   --set configuration.backupStorageLocation.bucket=velero   --set configuration.backupStorageLocation.config.region=minio   --set configuration.backupStorageLocation.config.s3ForcePathStyle=true   --set configuration.backupStorageLocation.config.s3Url=http://minio.velero.svc:9000   --set snapshotsEnabled=false
helm install velero vmware-tanzu/velero -n velero   --set configuration.provider=aws   --set-file credentials.secretContents.cloud=<(echo -e "[default]\naws_access_key_id=minio\naws_secret_access_key=minio123")   --set configuration.backupStorageLocation[0].name=minio   --set configuration.backupStorageLocation[0].bucket=velero   --set configuration.backupStorageLocation[0].provider=aws   --set configuration.backupStorageLocation[0].config.region=minio   --set configuration.backupStorageLocation[0].config.s3ForcePathStyle=true   --set configuration.backupStorageLocation[0].config.s3Url=http://minio.velero.svc:9000   --set snapshotsEnabled=false
helm install velero vmware-tanzu/velero -n velero   --set-file credentials.secretContents.cloud=<(echo -e "[default]\naws_access_key_id=minio\naws_secret_access_key=minio123")   --set configuration.backupStorageLocation[0].name=minio   --set configuration.backupStorageLocation[0].bucket=velero   --set configuration.backupStorageLocation[0].provider=aws   --set configuration.backupStorageLocation[0].config.region=minio   --set configuration.backupStorageLocation[0].config.s3ForcePathStyle=true   --set configuration.backupStorageLocation[0].config.s3Url=http://minio.velero.svc:9000   --set snapshotsEnabled=false
helm install velero vmware-tanzu/velero -n velero >   --set-file credentials.secretContents.cloud=<(echo -e "[default]\naws_access_key_id=minio\naws_secret_access_key=minio123") >   --set configuration.backupStorageLocation[0].name=minio >   --set configuration.backupStorageLocation[0].bucket=velero >   --set configuration.backupStorageLocation[0].provider=aws >   --set configuration.backupStorageLocation[0].config.region=minio >   --set configuration.backupStorageLocation[0].config.s3ForcePathStyle=true >   --set configuration.backupStorageLocation[0].config.s3Url=http://minio.velero.svc:9000 >   --set snapshotsEnabled=false
helm status velero -n velero
kubectl get events -n velero --sort-by=.metadata.creationTimestamp
kubectl -n velero delete deployment minio
kubectl -n velero create deployment minio --image=minio/minio   -- /usr/bin/minio server /data --console-address ":9001"
nano minio-deploy.yaml
kubectl apply -f minio-deploy.yaml
kubectl get pods -n velero
kubectl get svc -n velero
nano minio-deploy.yaml
kubectl apply -f minio-deploy.yaml
nano velero-values.yaml 
helm upgrade --install velero vmware-tanzu/velero -n velero -f velero-values.yaml
kubectl get pods -n velero
nano minio-deploy.yaml
kubectl apply -f minio-deploy.yaml
kubectl get pods -n velero
kubectl logs -n velero minio-57776bf69d-kzbgj
nano minio-deploy.yaml 
kubectl delete deploy minio -n velero
kubectl delete svc minio minio-console -n velero
kubectl apply -f minio-deploy.yaml
kubectl get pods -n velero
kubectl delete deploy minio -n velero
kubectl delete svc minio minio-console -n velero
ls
nano minio-pvc.yaml 
kubectl apply -f minio-pvc.yaml
kubectl get pods -n velero
kubectl get pvc -n velero
kubectl get pods -n velero -w
kubectl delete deploy minio -n velero
kubectl delete pvc minio-pvc -n velero
kubectl delete pv minio-pv
nano minio-hostpath.yaml
kubectl apply -f minio-hostpath.yaml
kubectl apply -f minio-hostpath.yaml -n velero
kubectl get pods -n velero -o wide
kubectl get pvc -n velero
kubectl get nodes -o wide
kubectl get nodes --show-labels
nano minio-hostpath.yaml 
kubectl apply -f minio-hostpath.yaml
kubectl delete pvc minio-pvc -n velero
kubectl delete pod -n velero -l app=minio
kubectl apply -f minio-hostpath.yaml
kubectl get pods -n velero -o wide
kubectl get pods -n velero
kubectl get nodes -o wide
ls
nano minio-hostpath.yaml 
kubectl apply -f minio-hostpath.yaml
kubectl get pods -n velero
kubectl get svc -n velero
sudo ufw allow 30001/tcp
kubectl get pods -n velero
kubectl logs minio-5588799cd4-kvln2 -n velero
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.14.0/deploy/static/provider/cloud/deploy.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/cloud/deploy.yaml
kubectl get pods -n ingress-nginx
kubectl describe pod ingress-nginx-controller-7df9fc45fd-9z68d -n ingress-nginx
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/cloud/admission.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/cloud/deploy.yaml
kubectl get pods -n ingress-nginx -w
kubectl get pods -n ingress-nginx
kubectl describe pod ingress-nginx-controller-7df9fc45fd-9z68d -n ingress-nginx
kubectl port-forward svc/minio-console -n velero 9001:9001
sudo ufw allow 30001/tcp
kubectl get pods -n velero -o wide
kubectl get svc -n velero
tailscale ip -4
kubectl port-forward --address 0.0.0.0 svc/minio-console -n velero 9001:9001
kubectl port-forward svc/minio-console -n velero 9001:9001
kubectl -n ingress-nginx create secret tls ingress-nginx-admission   --cert=/etc/ssl/certs/tls.crt   --key=/etc/ssl/private/tls.key
kubectl get pods -n ingress-nginx -w
clear
nano minio-console-ingress.yaml
cat apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
spec:
clear
cat minio-console-ingress.yaml 
kubectl apply -f minio-console-ingress.yaml
sudo apt update
sudo apt install wget unzip -y
kubectl port-forward svc/minio-console -n velero 9001:9001 &
ngrok http 9001
kubectl port-forward svc/minio-console -n velero 9002:9001
sudo snap install ngrok
ngrok http 9002
ngrok config add-authtoken 32KHbES3psiAkxb74vmiDb723MV_4NeNiaBPQQchuaCM9mix9
kubectl port-forward svc/minio-console -n velero 9002:9001
ngrok http 9002
which kubectl
ngrok http 9002
sudo systemctl daemon-reload
sudo systemctl restart minio-portforward
sudo systemctl status minio-portforward
sudo systemctl stop minio-portforward
sudo lsof -i :9001
sudo kill 676651
sudo systemctl daemon-reload
sudo nano /etc/systemd/system/minio-portforward.service
sudo systemctl daemon-reload
sudo systemctl restart minio-portforward
sudo systemctl status minio-portforward
lcear
clear
psql -h 192.168.217.131 -U awxuser -d awxdb
sudo apt update
sudo apt install -y postgresql-client
psql -h 192.168.217.131 -U awxuser -d awxdb
ls
mkdir -p ~/projects/{awx,minio,velero,k8s,ansible}
ls
mv ~/awx-kustomization.yaml ~/projects/awx/
mkdir -p ~/projects/ansible/inventory
mv ~/hosts ~/projects/ansible/inventory/hosts.ini
mv ~/minio-*.yaml ~/projects/minio/
mv ~/velero-values.yaml ~/projects/velero/
mv ~/cloud-credentials ~/projects/velero/
mv ~/k8s ~/projects/
mkdir -p ~/bin
mv ~/kubectl ~/bin/
mv ~/cri-dockerd* ~/bin/
echo 'export PATH=$HOME/bin:$PATH' >> ~/.bashrc
source ~/.bashrc
cd ~/projects
git init
nano ~/projects/.gitignore
cd ~/projects
git add .
git commit -m "Initial commit: structured AWX, MinIO, Velero, K8s, and Ansible configs"
cd ~/projects
# Tambahkan remote GitHub (ganti dengan repo URL kamu)
git remote add origin git@/infra-projects.git
git remote add origin git@github.com:MamoDhefin/infra-projects.git
git remote -v
git remote set-url origin git@github.com:MamoDhefin/infra-projects.git
git remote remove origin
git remote add origin git@github.com:MamoDhefin/infra-projects.git
git push -u origin master
git config --global user.name "Rahman Muhammad"
git config --global user.email "rahmanbca1@gmail.com"
echo "# Infra Projects" > README.md
git add .
git commit -m "Initial commit"
git branch
git push -u origin master
ls -al ~/.ssh
ssh-keygen -t ed25519 -C "rahman@example.com"
ssh-keygen -t ed25519 -C "rahmanbca1@gmail.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com
git push -u origin master
git status
git add .
git commit -m "Update: konfigurasi MinIO ingress"
git push
ansible-galaxy collection install community.postgresql
ansible-playbook -i hosts ansible/playbooks/postgres_setup.yml
ls
cd ansible/
nano postgresql-setup.yml
ls
cd inventory/
s
ls
cd ..
ls
cd ..
pwd
ls
cd ~/projects/ansible
mkdir -p inventories playbooks group_vars
touch inventories/hosts.yml playbooks/postgresql-setup.yml group_vars/dbserver.yml
ls
cd inventories/
nano hosts.yml
cd .
cd ..
cd group_vars/
nano dbserver.yml
ls
cd ..
ls
cd playbooks/
nano postgresql-setup.yml 
ansible-playbook -i ansible/inventories/hosts.yml ansible/playbooks/postgresql-setup.yml
ansible-playbook -i ../inventories/hosts.yml postgresql-setup.yml
ansible-vault create ansible/group_vars/all/vault.yml
ls
cd ansible/
ls
cd ..
ls
cd inventories/
ls
nano hosts.yml 
cat hosts.yml 
master@master:~/projects/ansible/inventories$ master@master:~/projects/ansible/inventories$ cat hosts.yml
all:
cd ~/projects/ansible/playbooks
ansible-playbook -i ../inventories/hosts.yml postgresql-setup.yml --ask-vault-pass
mv ~/projects/ansible/playbooks/ansible/group_vars ~/projects/ansible/group_vars
ansible-vault edit ~/projects/ansible/group_vars/all/vault.yml
cd
ls
cd projects/
ls
cd ansible/
ls
cd ~/projects/infra-projects
ls
rm -rf ansible/inventory/ansible
mkdir -p ansible/inventories
mv ansible/inventory/hosts.ini ansible/inventories/hosts.yml
ls
rm inventory/
sudo rm inventory/
ls
rm -rf inventory
mkdir -p inventories/dev/group_vars
mv group_vars/* inventories/dev/group_vars/
rm -rf group_vars
mv ansible roles
mkdir -p playbooks
mv postgresql-setup.yml playbooks/
ls
cd ~/projects/ansible/
nano ansible.cfg
ls
cd inventories/
ls
cd dev/
ls
mv ansible/inventory/ansible/inventories/hosts.yml ansible/inventories/dev/
mkdir -p ansible/inventories/dev
mv ansible/inventory/ansible/inventories/hosts.yml ansible/inventories/dev/
mkdir -p ansible/inventories
mv ansible/inventory/ansible/inventories/* ansible/inventories/
ls -R ansible
find . -name "hosts.yml"
git status
git log -- ../../inventory/hosts.yml
git checkout <commit_id> -- ../../inventory/hosts.yml
git log -- ../../inventory/hosts.yml
git log -- ../../inventory/hosts.ini
git checkout ce08a2e9a0028941216dc78f293413bbda098213 -- ../../inventory/hosts.ini
ls -l ../../inventory
mkdir -p ../../ansible/inventories/dev
mv ../../inventory/hosts.ini ../../ansible/inventories/dev/
#!/bin/bash
set -e
echo "===> 1. Restore hosts.ini dari commit awal..."
git checkout ce08a2e9a0028941216dc78f293413bbda098213 -- inventory/hosts.ini || true
echo "===> 2. Bikin struktur baru..."
mkdir -p ansible/inventories/dev
mkdir -p ansible/playbooks
mkdir -p ansible/roles
mkdir -p manifests/{awx,k8s,minio,velero}
mkdir -p docs
echo "===> 3. Pindahin inventory lama ke folder baru..."
if [ -f inventory/hosts.ini ]; then     mv inventory/hosts.ini ansible/inventories/dev/; fi
echo "===> 4. Pindahin roles (awx, k8s, minio, velero) ke tempatnya..."
for role in awx k8s minio velero; do     if [ -d "$role" ]; then         mv "$role" ansible/roles/;     fi; done
echo "===> 5. Bikin playbooks dasar..."
cat > ansible/playbooks/awx.yml <<'EOF'
- name: Deploy AWX
  hosts: awx
  roles:
    - awx
EOF

cat > ansible/playbooks/k8s.yml <<'EOF'
- name: Setup Kubernetes
  hosts: k8s
  roles:
    - k8s
EOF

cat > ansible/playbooks/minio.yml <<'EOF'
- name: Deploy MinIO
  hosts: minio
  roles:
    - minio
EOF

cat > ansible/playbooks/velero.yml <<'EOF'
- name: Setup Velero Backup
  hosts: velero
  roles:
    - velero
EOF

echo "===> 6. Rapihin selesai! Struktur akhir:"
tree -L 3 ansible manifests docs || ls -R ansible manifests docs
lcear
clear
psql -h 192.168.217.131 -U awxuser -d awxdb
sudo apt update
sudo apt install -y postgresql-client
psql -h 192.168.217.131 -U awxuser -d awxdb
ls
mkdir -p ~/projects/{awx,minio,velero,k8s,ansible}
ls
mv ~/awx-kustomization.yaml ~/projects/awx/
mkdir -p ~/projects/ansible/inventory
mv ~/hosts ~/projects/ansible/inventory/hosts.ini
mv ~/minio-*.yaml ~/projects/minio/
mv ~/velero-values.yaml ~/projects/velero/
mv ~/cloud-credentials ~/projects/velero/
mv ~/k8s ~/projects/
mkdir -p ~/bin
mv ~/kubectl ~/bin/
mv ~/cri-dockerd* ~/bin/
echo 'export PATH=$HOME/bin:$PATH' >> ~/.bashrc
source ~/.bashrc
cd ~/projects
git init
nano ~/projects/.gitignore
cd ~/projects
git add .
git commit -m "Initial commit: structured AWX, MinIO, Velero, K8s, and Ansible configs"
cd ~/projects
# Tambahkan remote GitHub (ganti dengan repo URL kamu)
git remote add origin git@/infra-projects.git
git remote add origin git@github.com:MamoDhefin/infra-projects.git
git remote -v
git remote set-url origin git@github.com:MamoDhefin/infra-projects.git
git remote remove origin
git remote add origin git@github.com:MamoDhefin/infra-projects.git
git push -u origin master
git config --global user.name "Rahman Muhammad"
git config --global user.email "rahmanbca1@gmail.com"
echo "# Infra Projects" > README.md
git add .
git commit -m "Initial commit"
git branch
git push -u origin master
ls -al ~/.ssh
ssh-keygen -t ed25519 -C "rahman@example.com"
ssh-keygen -t ed25519 -C "rahmanbca1@gmail.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com
git push -u origin master
git status
git add .
git commit -m "Update: konfigurasi MinIO ingress"
git push
ansible-galaxy collection install community.postgresql
ansible-playbook -i hosts ansible/playbooks/postgres_setup.yml
ls
cd ansible/
nano postgresql-setup.yml
ls
cd inventory/
s
ls
cd ..
ls
cd ..
pwd
ls
cd ~/projects/ansible
mkdir -p inventories playbooks group_vars
touch inventories/hosts.yml playbooks/postgresql-setup.yml group_vars/dbserver.yml
ls
cd inventories/
nano hosts.yml
cd .
cd ..
cd group_vars/
nano dbserver.yml
ls
cd ..
ls
cd playbooks/
nano postgresql-setup.yml 
ansible-playbook -i ansible/inventories/hosts.yml ansible/playbooks/postgresql-setup.yml
ansible-playbook -i ../inventories/hosts.yml postgresql-setup.yml
ansible-vault create ansible/group_vars/all/vault.yml
ls
cd ansible/
ls
cd ..
ls
cd inventories/
ls
nano hosts.yml 
cat hosts.yml 
master@master:~/projects/ansible/inventories$ master@master:~/projects/ansible/inventories$ cat hosts.yml
all:
cd ~/projects/ansible/playbooks
ansible-playbook -i ../inventories/hosts.yml postgresql-setup.yml --ask-vault-pass
mv ~/projects/ansible/playbooks/ansible/group_vars ~/projects/ansible/group_vars
ansible-vault edit ~/projects/ansible/group_vars/all/vault.yml
cd
ls
cd projects/
ls
cd ansible/
ls
cd ~/projects/infra-projects
ls
rm -rf ansible/inventory/ansible
mkdir -p ansible/inventories
mv ansible/inventory/hosts.ini ansible/inventories/hosts.yml
ls
rm inventory/
sudo rm inventory/
ls
rm -rf inventory
mkdir -p inventories/dev/group_vars
mv group_vars/* inventories/dev/group_vars/
rm -rf group_vars
mv ansible roles
mkdir -p playbooks
mv postgresql-setup.yml playbooks/
ls
cd ~/projects/ansible/
nano ansible.cfg
ls
cd inventories/
ls
cd dev/
ls
mv ansible/inventory/ansible/inventories/hosts.yml ansible/inventories/dev/
mkdir -p ansible/inventories/dev
mv ansible/inventory/ansible/inventories/hosts.yml ansible/inventories/dev/
mkdir -p ansible/inventories
mv ansible/inventory/ansible/inventories/* ansible/inventories/
ls -R ansible
find . -name "hosts.yml"
git status
git log -- ../../inventory/hosts.yml
git checkout <commit_id> -- ../../inventory/hosts.yml
git log -- ../../inventory/hosts.yml
git log -- ../../inventory/hosts.ini
git checkout ce08a2e9a0028941216dc78f293413bbda098213 -- ../../inventory/hosts.ini
ls -l ../../inventory
mkdir -p ../../ansible/inventories/dev
mv ../../inventory/hosts.ini ../../ansible/inventories/dev/
#!/bin/bash
set -e
echo "===> 1. Restore hosts.ini dari commit awal..."
git checkout ce08a2e9a0028941216dc78f293413bbda098213 -- inventory/hosts.ini || true
echo "===> 2. Bikin struktur baru..."
mkdir -p ansible/inventories/dev
mkdir -p ansible/playbooks
mkdir -p ansible/roles
mkdir -p manifests/{awx,k8s,minio,velero}
mkdir -p docs
echo "===> 3. Pindahin inventory lama ke folder baru..."
if [ -f inventory/hosts.ini ]; then     mv inventory/hosts.ini ansible/inventories/dev/; fi
echo "===> 4. Pindahin roles (awx, k8s, minio, velero) ke tempatnya..."
for role in awx k8s minio velero; do     if [ -d "$role" ]; then         mv "$role" ansible/roles/;     fi; done
echo "===> 5. Bikin playbooks dasar..."
cat > ansible/playbooks/awx.yml <<'EOF'
- name: Deploy AWX
  hosts: awx
  roles:
    - awx
EOF

cat > ansible/playbooks/k8s.yml <<'EOF'
- name: Setup Kubernetes
  hosts: k8s
  roles:
    - k8s
EOF

cat > ansible/playbooks/minio.yml <<'EOF'
- name: Deploy MinIO
  hosts: minio
  roles:
    - minio
EOF

cat > ansible/playbooks/velero.yml <<'EOF'
- name: Setup Velero Backup
  hosts: velero
  roles:
    - velero
EOF

echo "===> 6. Rapihin selesai! Struktur akhir:"
tree -L 3 ansible manifests docs || ls -R ansible manifests docs
git status
git add -A
git commit -m "Restructure repo: move hosts.ini to ansible/inventories/dev, add roles/playbooks/manifests"
git push origin master
clear
ngrok http 9002
sudo systemctl status postgresql
kubectl get pods -n awx
ssh worker@192.168.217.131
ls
cd projects/
ls
cd ansible/
ls
cat ansible.cfg 
ls
cd playbooks/
ls
cat create_db_user.yaml 
ls
cd ..
cd inventories/
ls
cat hosts.yml 
cd ..
sudo nano playbooks/create_db_user.yaml
cat inventories/hosts.yml 
cat ansible.cfg 
cat playbooks/create_db_user.yaml 
sudo nano playbooks/create_db_user.yaml 
sudo nano playbooks/postgresql-setup.yml 
cd ~/projects/ansible
git init
git add .
git commit -m "Initial commit - add Ansible project structure and playbooks"
git remote add origin https://github.com/username/ansible-project.git
git branch -M main
git push -u origin main
git remote add origin git@github.com:cd ~/projects/ansible/ansible-project.git
git remote -v
git remote add origin https://github.com/MamoDhefin/infra-projects.git
git pull origin main
git pull origin master
git remote set-url origin git@github.com:MamoDhefin/infra-projects.git
git pull origin main
git pull origin master
git config pull.rebase false
git pull origin master --no-rebase
git@github.com:MamoDhefin/infra-projects.git
cd ~/projects/ansible
git init
git add .
git commit -m "Initial commit - Ansible project for AWX"
git remote add origin git@github.com:MamoDhefin/infra-projects.git
git branch -M master
git push -u origin master
ssh-keygen -t rsa -b 4096 -C "awx@myserver"
cat ~/.ssh/id_rsa.pub
ssh worker@192.168.217.131
ansible-galaxy collection install community.postgresql
cd ~/projects/ansible
git init
git add .
git commit -m "Initial commit - Ansible project"
git remote add origin git@github.com:MamoDhefin/infra-projects.git
git branch -M master
git push -u origin master
nano playbooks/create_db_user.yaml 
sudo nano playbooks/create_db_user.yaml 
ls
cd playbooks/
ls
cd ..
cd inventories/
ls
cd dev/
ls
sudo nano hosts.yml 
cat hosts.yml 
cd ..
ls
cat hosts.yml 
sudo nano hosts.yml 
cd ..
nano playbooks/create_db_user.yaml 
sudo nano requirements.yml
mkdir ~/ee_custom
cd ~/ee_custom
sudo nano Dockerfile
ls -l
cat Dockerfile
docker build -t awx-ee-custom:latest .
sudo docker build -t awx-ee-custom:latest .
sudo nano Dockerfile
sudo docker build -t awx-ee-custom:latest .
mv ~/ee_custom/Dockerfile ./ee_custom/
cd ~/projects/ansible
git add ee_custom/Dockerfile
git commit -m "Add Dockerfile for custom Execution Environment"
git push origin master
git add ee_custom/Dockerfile -m "Add Dockerfile …"
mv ~/ee_custom/Dockerfile ~/projects/ansible/ee_custom/
mkdir ~/projects/ansible/ee_custom
mv ~/ee_custom/Dockerfile ~/projects/ansible/ee_custom/
cd ~/projects/ansible
git add ee_custom/Dockerfile
git add requirements.yml 
git commit -m "Add Dockerfile for custom Execution Environment"
git pull origin master --rebase
git status
git add inventories/hosts.yml playbooks/create_db_user.yaml
git commit -m "Fix inventory and playbook for AWX"
git pull origin master --rebase
git push origin master
ls
cd ansible/
ls
cd playbooks/
ls
cat create_db_user.yaml 
sudo nano create_db_user.yaml 
psql -U awxuser -d awxdb -h 192.168.217.131 -c "\du"
sudo nano create_db_user.yaml 
git add playbooks/create_db_user.yaml
git commit -m "Add create_db_user playbook"
git push origin master
cd ~/projects/ansible/ansible/playbooks
git status
git add create_db_user.yaml
git commit -m "Add create_db_user playbook"
git push origin master
cat create_db_user.yaml 
ls
cd ..
ls
cd ..
ls
cd ansible/
ls
cd inventories/
ls
cd dev/
ls
cd ..
ls
cd ..
ls
cat ansible.cfg
cd ~/projects/ansible/ansible/inventories
rm hosts.yml
ls
cat dev/hosts.yml 
sudo nano dev/hosts.yml
git add inventories/dev/hosts.yml
cd ~/projects/
git add inventories/dev/hosts.yml
cd ~/projects/ansible/ansible
mv ansible/* .
ls -l
cd ~/projects/ansible/ansible
sudo mv ansible/* .
git add inventories/dev/hosts.yml
git commit -m "Fix inventory group Worker_DB"
git push origin master
cd ~/projects/ansible
mkdir -p inventories/dev/group_vars
mkdir -p playbooks
mkdir -p docs
mkdir -p ee_custom
mkdir -p awx
mkdir -p k8s
mkdir -p minio
mkdir -p velero
mv create_db_user.yaml playbooks/
mv postgresql-setup.yml playbooks/
mv awx.yml playbooks/
mv k8s.yml playbooks/
mv minio.yml playbooks/
mv velero.yml playbooks/
find ~/projects/ansible -name "*.yaml"
mkdir -p ~/projects/ansible/playbooks
mkdir -p ~/projects/ansible/inventories/dev/group_vars
mkdir -p ~/projects/ansible/docs
mkdir -p ~/projects/ansible/ee_custom
mkdir -p ~/projects/ansible/awx
mkdir -p ~/projects/ansible/k8s
mkdir -p ~/projects/ansible/minio
mkdir -p ~/projects/ansible/velero
mv ~/projects/ansible/ansible/playbooks/*.yaml ~/projects/ansible/playbooks/
mv ~/projects/ansible/k8s/*.yaml ~/projects/ansible/k8s/
mv ~/projects/ansible/minio/*.yaml ~/projects/ansible/minio/
mv ~/projects/ansible/velero/*.yaml ~/projects/ansible/velero/
mv ~/projects/ansible/awx/*.yaml ~/projects/ansible/awx/
mv ~/projects/ansible/ansible/playbooks/*.yaml ~/projects/ansible/playbooks/
mv ~/projects/ansible/k8s/*.yaml ~/projects/ansible/k8s/
mv ~/projects/ansible/minio/*.yaml ~/projects/ansible/minio/
mv ~/projects/ansible/velero/*.yaml ~/projects/ansible/velero/
mv ~/projects/ansible/awx/*.yaml ~/projects/ansible/awx/
rm -rf ~/projects/ansible/ansible
tree -L 2 ~/projects/ansible
cd ~/projects/ansible
git status
git add -A
git commit -m "Restructure project: remove duplicates, move playbooks & inventories"
git pull origin master --rebase
git push origin master
cd
ls
cd ~/projects/ansible
ls
cd ~/projects/ansible
git status
git add .
git commit -m "Restructure project: move playbooks, inventories, ee_custom, etc"
git pull origin master --rebase
git push origin master
psql -U awxuser -d awxdb -h 192.168.217.131 -c "\du"
cat playbooks/create_db_user.yaml
ls
cat ansible.cfg 
sudo cat inventories/dev/hosts.yml
sudo nano inventories/dev/hosts.yml
ansible Worker_DB -i inventories/dev/hosts.yml -m ping
sudo ansible Worker_DB -i inventories/dev/hosts.yml -m ping
cd inventories/dev/group_vars/
ls
sudo nano Worker_DB.yml
cd group_vars/
ls
sudo nano inventories/dev/hosts.yml
cd ..
ls
cd ..
ls
sudo nano hosts.yml 
sudo cat inventories/dev/group_vars/Worker_DB.yml
sudo nano inventories/dev/group_vars/Worker_DB.yml
sudo nano /inventories/dev/group_vars/Worker_DB.yml
cd ..
cd dev/
cd group_vars/
ls
sudo nano Worker_DB.yml
cat Worker_DB.yml 
cd ..
ls
cd playbooks/
ls
cat create_db_user.yaml
sudo nano create_db_user.yaml 
cd ~/projects/ansible
git status
git add .
git commit -m "Deskripsi perubahan"
git add playbooks/create_db_user.yaml
git commit -m "Add create_db_user playbook"
git pull origin master --rebase
git push origin master
ls /var/lib/awx/projects/_13__ansible_db_project/playbooks
cd ~/projects/ansible
mkdir -p ee_custom playbooks inventories/dev/group_vars awx k8s minio velero docs
mv playbooks/*.yaml playbooks/  # jika playbooks ada di folder lain
mv k8s/*.yaml k8s/
mv minio/*.yaml minio/
mv velero/*.yaml velero/
mv awx/*.yaml awx/
mv docs/*.md docs/
git status
git add .
git commit -m "Restructure project directories"
git push origin master
kubectl describe secret dashboard-admin-token-abcde -n kube-system
kubectl get serviceaccounts -n kube-system
kubectl get secret -n kube-system | grep dashboard-admin
cd
master@master:~/projects/ansible$ kubectl get secret -n kube-system | grep dashboard-admin
No resources found in kube-system namespace.
history
kubectl get pods -n
kubectl get serviceaccounts -n kube-system
kubectl create serviceaccount dashboard-admin -n kube-system
kubectl create clusterrolebinding dashboard-admin-binding   --clusterrole=cluster-admin   --serviceaccount=kube-system:dashboard-admin
kubectl get secret -n kube-system | grep dashboard-admin
kubectl describe secret dashboard-admin-token-xxxxx -n kube-system
kubectl create token dashboard-admin -n kube-system
clear
history
kubectl get pods -n
kubectl get pods
kubectl get nodes
sudo systemctl status kubelet
docker ps | grep kube-apiserver
sudo docker ps | grep kube-apiserver
clear
sudo systemctl status kubelet
sudo docker ps | grep kube-apiserver
sudo crictl ps | grep kube-apiserver
ls -l /etc/kubernetes/manifests/
sudo ls -l /etc/kubernetes/manifests/s
sudo ls -l /etc/kubernetes/manifests/
sudo journalctl -u kubelet -f
sudo systemctl status containerd
sudo crictl images
sudo crictl rmi registry.k8s.io/etcd:3.6.4-0
sudo kubeadm config images pull
sudo systemctl stop kubelet
sudo systemctl stop containerd
sudo rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs
sudo systemctl start containerd
sudo systemctl start kubelet
sudo kubeadm config images pull
sudo crictl ps | grep etcd
sudo crictl ps | grep kube-apiserver
sudo kubeadm config images pull --v=5
sudo crictl rmi registry.k8s.io/etcd:3.6.4-0
sudo crictl rmi registry.k8s.io/kube-apiserver:v1.34.0
sudo crictl rmi registry.k8s.io/kube-controller-manager:v1.34.0
sudo crictl rmi registry.k8s.io/kube-scheduler:v1.34.0
sudo crictl images | grep kube-apiserver
sudo crictl rmi registry.k8s.io/kube-apiserver:v1.34.1
sudo ctr --namespace k8s.io snapshots ls | grep kube-apiserver
sudo ctr --namespace k8s.io snapshots rm f464af4b9b251ebe8a7c2f186aff656f0892f6cb159837a6ce8fd63842e83e35
sudo systemctl stop containerd
sudo rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/*
sudo systemctl start containerd
sudo kubeadm config images pull
sudo ctr --namespace k8s.io snapshots ls | grep kube-proxy
sudo ctr --namespace k8s.io snapshots rm e3cf5c436a7001d8672c300fbd186208bd71bf77f249375c9d3e9706ac83c6d9
sudo kubeadm config images pull
sudo systemctl stop containerd
sudo rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/*
sudo systemctl start containerd
sudo kubeadm config images pull
sudo ctr --namespace k8s.io images rm registry.k8s.io/kube-proxy:v1.34.1
sudo ctr --namespace k8s.io content rm sha256:e3cf5c436a7001d8672c300fbd186208bd71bf77f249375c9d3e9706ac83c6d9
sudo ctr --namespace k8s.io snapshots ls | grep kube-proxy
sudo systemctl restart containerd
sudo crictl pull registry.k8s.io/kube-proxy:v1.34.1
sudo kubeadm config images pull
sudo ctr --namespace k8s.io content rm sha256:e3cf5c436a7001d8672c300fbd186208bd71bf77f249375c9d3e9706ac83c6d9
sudo ctr --namespace k8s.io snapshots ls | grep kube-proxy
sudo ctr --namespace k8s.io snapshots rm <snapshot_ID>
sudo systemctl restart containerd
sudo crictl pull registry.k8s.io/kube-proxy:v1.34.1
sudo systemctl stop containerd
sudo rm -rf /var/lib/containerd/io.containerd.content.v1.content/*
sudo rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/*
sudo systemctl start containerd
set -e
sudo nano reset_containerd.sh
chmod +x reset_containerd.sh
sudo chmod +x reset_containerd.sh
./reset_containerd.sh
ls
rm reset_containerd.sh 
ls
cd projects/
ls
cd k8s/
ls
cd ..
ls
sudo systemctl status containerd --no-pager
sudo crictl images | egrep 'etcd|kube-apiserver|kube-controller-manager|kube-scheduler|kube-proxy|coredns|pause'
sudo crictl pull registry.k8s.io/coredns/coredns:v1.12.1
sudo crictl pull registry.k8s.io/pause:3.10.1
sudo crictl images | egrep 'etcd|kube-apiserver|kube-controller-manager|kube-scheduler|kube-proxy|coredns|pause'
sudo crictl rmi registry.k8s.io/kube-apiserver:v1.34.0
sudo crictl rmi registry.k8s.io/kube-controller-manager:v1.34.0
sudo crictl rmi registry.k8s.io/kube-scheduler:v1.34.0
sudo crictl rmi registry.k8s.io/pause:3.8
sudo crictl images | egrep 'etcd|kube-apiserver|kube-controller-manager|kube-scheduler|kube-proxy|coredns|pause'
sudo kubeadm init   --pod-network-cidr=10.244.0.0/16   --kubernetes-version=v1.34.1
sudo kubeadm reset -f
sudo ip link delete cni0
sudo ip link delete flannel.1
sudo rm -rf /var/lib/cni/
sudo iptables -F
sudo iptables -t nat -F
sudo iptables -t mangle -F
sudo iptables -X
sudo rm -rf /var/lib/etcd
sudo rm -rf ~/.kube
sudo kubeadm init   --pod-network-cidr=10.244.0.0/16   --kubernetes-version=v1.34.1
sudo lsof -i :6443
sudo kill -9 185117
sudo systemctl stop kubelet
sudo rm -rf /etc/kubernetes/manifests/*
sudo kubeadm init   --pod-network-cidr=10.244.0.0/16   --kubernetes-version=v1.34.1
mkdir -p $HOME/.kube
kubectl get node
kubectl get pods
kubectl get pod
kubeadm token create --print-join-command
kubectl get pods
kubectl get nodes -o wide
kubectl get ns
kubectl get pods -n awx
kubectl get pods -n velero
kubectl get pods -n minio
kubectl get pods -n kube-system
kubectl get svc -A
kubectl get pv
kubectl get pvc -A
kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-provisioner/master/deploy/local-path-storage.yaml
kubectl get sc
kubectl apply -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.7.0/aio/deploy/recommended.yaml
ls
cd projects/
ls
cd k8s/
ls
cat ~/projects/k8s/kubernetes-dashboard-lb.yaml
kubectl apply -f ~/projects/k8s/kubernetes-dashboard-lb.yaml
ls
cd ..
ls
ls ~/projects/awx
ls ~/projects/minio
ls ~/projects/velero
kubectl apply -f ~/projects/k8s/kubernetes-dashboard-lb.yaml
kubectl apply -f ~/projects/minio/minio-pvc.yaml
kubectl apply -f ~/projects/minio/minio-hostpath.yaml
kubectl apply -f ~/projects/minio/minio-deploy.yaml
kubectl apply -f ~/projects/minio/minio-console-ingress.yaml
kubectl create ns velero
kubectl apply -f ~/projects/minio/minio-pvc.yaml
kubectl apply -f ~/projects/minio/minio-hostpath.yaml
kubectl apply -f ~/projects/minio/minio-deploy.yaml
kubectl apply -f ~/projects/minio/minio-console-ingress.yaml
kubectl get pods -n velero
kubectl get svc -n velero
kubectl get svc -n
kubectl get svc -n -a
kubectl get svc -a
kubectl get svc
kubectl get svc -A
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.14.3/config/manifests/metallb-native.yaml
ls
cd k8s/
ls
cat kubernetes-dashboard-lb.yaml 
cd ..
ls
cd ansible/
ls
cd velero/
ls
cd ..
cd docs/
ls
cd ..
ls
cd projects/
ls
cd ansible/
ls
cd minio/
ls
cd ~/projects/ansible
rm -rf minio velero k8s awx
ls
cd ..
ls
sudo nano ~/projects/README.md
kubectl get pods -n metallb-system
ls
cd k8s/
ls
sudo nano metallb-config.yaml
kubectl get svc -A
sudo nano metallb-config.yaml
pwd
ls
kubectl apply -f ~/projects/k8s/metallb-config.yaml
kubectl get pods -n metallb-system -o wide
kubectl get svc -n metallb-system
kubectl logs -n metallb-system -l app=controller
kubectl logs -n metallb-system webhook-service
kubectl apply -f ~/projects/k8s/metallb-config.yaml --validate=false
kubectl delete -f https://raw.githubusercontent.com/metallb/metallb/v0.14.3/config/manifests/metallb-native.yaml
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.14.3/config/manifests/metallb.yaml
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb.yaml
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb-native.yaml
ls
nano ~/projects/k8s/metallb-config-layer2.yaml
kubectl apply -f ~/projects/k8s/metallb-config-layer2.yaml
kubectl get svc -n kubernetes-dashboard
kubectl delete -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb-native.yaml
kubectl delete configmap config -n metallb-system
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.13.12/config/manifests/metallb.yaml
kubectl get svc -n kubernetes-dashboard
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.12.1/manifests/metallb.yaml
kubectl delete -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb-native.yaml
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.12.1/config/manifests/metallb.yaml
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb.yaml
kubectl get svc -n metallb-system
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb.yaml
helm upgrade --install metallb metallb/metallb --namespace metallb-system --set crds.validationFailurePolicy=Ignore
helm repo add metallb https://metallb.github.io/metallb
helm repo update
kubectl create namespace metallb-system
helm install metallb metallb/metallb --namespace metallb-system
ls
nano metallb-config.yaml
kubectl apply -f metallb-config.yaml
kubectl delete namespace metallb-system --ignore-not-found
kubectl get crds | grep metallb.io | awk '{print $1}' | xargs kubectl delete crd --ignore-not-found
helm repo add metallb https://metallb.github.io/metallb
helm repo update
kubectl create namespace metallb-system
helm install metallb metallb/metallb --namespace metallb-system
kubectl get pods -n metallb-system -w
kubectl get pods -n metallb-system
kubectl apply -f metallb-config-layer2.yaml
kubectl get svc -n kubernetes-dashboard
kubectl get svc -n awx
kubectl get svc -n kubernetes-dashboard
kubectl delete svc kubernetes-dashboard -n kubernetes-dashboard
kubectl apply -f kubernetes-dashboard-lb.yaml
kubectl get svc -n kubernetes-dashboard
kubectl get ippools -n metallb-system
kubectl get ipaddresspools -n metallb-system
ls
nano metallb-config-layer2.yaml 
kubectl apply -f ~/projects/k8s/metallb-config-layer2.yaml
kubectl delete namespace metallb-system --ignore-not-found
kubectl delete crd bfdprofiles.metallb.io bgpadvertisements.metallb.io bgppeers.metallb.io communities.metallb.io ipaddresspools.metallb.io l2advertisements.metallb.io servicebgpstatuses.metallb.io servicel2statuses.metallb.io --ignore-not-found
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb-native.yaml
kubectl get pods -n metallb-system -o wide
kubectl get svc -n metallb-system
kubectl get endpoints -n metallb-system
kubectl apply -f ~/projects/k8s/metallb-config-layer2.yaml
kubectl logs -n metallb-system -l app=controller
kubectl logs -n metallb-system -l app=speaker
kubectl -n metallb-system edit svc metallb-webhook-service
kubectl apply -f ~/projects/k8s/kubernetes-dashboard-lb.yaml
kubectl get pods -n metallb-system -o wide
kubectl get svc -n kubernetes-dashboard
kubectl get pods -n metallb-system -o wide
kubectl get svc -n metallb-system
kubectl describe svc metallb-webhook-service -n metallb-system
kubectl delete pod -l app=controller -n metallb-system
kubectl get pods -n metallb-system -w
kubectl apply -f ~/projects/k8s/metallb-config-layer2.yaml
kubectl delete validatingwebhookconfiguration metallb-webhook-configuration
kubectl apply -f ~/projects/k8s/metallb-config-layer2.yaml
kubectl get ipaddresspools -n metallb-system
kubectl get svc -n kubernetes-dashboard
ping 100.84.135.56
exit
history
get svc -n kubernetes-dashboard
kubectl get svc -A
tailscale ip -4
kubectl -n kubernetes-dashboard edit svc kubernetes-dashboard
kubectl -n kubernetes-dashboard get svc
sudo ufw status
sudo ufw allow 32000/tcp
sudo netstat -tulnp | grep 32000
sudo ss -tulnp | grep 32000
kubectl -n kubernetes-dashboard delete svc kubernetes-dashboard
ls
cd projects/
ls
cd k8s/
ls
cat kubernetes-dashboard-lb.yaml 
nano kubernetes-dashboard-nodeport.yaml
kubectl apply -f kubernetes-dashboard-nodeport.yaml
kubectl -n kubernetes-dashboard get svc
sudo ss -tulnp | grep 32000
sudo ufw status
sudo ufw allow 32000/tcp
kubectl proxy --address='0.0.0.0' --accept-hosts='.*'
tailscale status
tailscale ip -4
kubectl -n kubernetes-dashboard delete svc kubernetes-dashboard
ls
cat kubernetes-dashboard-lb.yaml 
cat metallb-config.yaml 
kubectl -n kubernetes-dashboard edit svc kubernetes-dashboard
kubectl apply -f ~/projects/k8s/kubernetes-dashboard-lb.yaml
kubectl -n kubernetes-dashboard get svc
history
kubectl get svc -A
kubectl get pods -n metallb-system
kubectl get pods -A -o wide
kubectl logs -n metallb-system deploy/controller
kubectl run tmp --rm -it --image=busybox --restart=Never -- nslookup kubernetes
kubectl delete pod -n metallb-system -l component=controller
cat /etc/resolv.conf
sudo nano /etc/resolv.conf
cat /etc/resolv.conf
kubectl delete pod -n kube-system -l k8s-app=kube-dns
kubectl run tmp --rm -it --image=busybox --restart=Never -- nslookup kubernetes
kubectl get pods -A -o wide
kubectl -n kube-system get configmap coredns -o yaml
kubectl -n kube-system edit configmap coredns
kubectl -n kube-system rollout restart deployment coredns
kubectl get pods -n kube-system -l k8s-app=kube-dns -w
kubectl run tmp --rm -it --image=busybox --restart=Never -- nslookup kubernetes
kubectl -n kube-system get svc kube-dns
kubectl run tmp --rm -it --image=busybox --restart=Never -- cat /etc/resolv.conf
kubectl -n kube-system get svc kube-dns -o wide
kubectl -n kube-system get pods -o wide | grep coredns
kubectl get pods -n awx -o wide
kubectl logs -n awx deploy/awx-web
kubectl exec -it <awx-web-pod> -n awx -- ping <db-host>
kubectl exec -it awx-web-d45f5c54d-vb6j4 -n awx -- ping -c 4 awx-postgres-15
kubectl exec -it awx-web-d45f5c54d-vb6j4 -n awx -- bash
kubectl run net-debug --rm -it --image=busybox --restart=Never -- sh
kubectl get svc -n awx
clear
kubectl run net-debug --rm -it -n awx --image=busybox --restart=Never -- sh
# lalu di dalam pod busybox
nslookup awx-postgres-15.awx.svc.cluster.local
nc -zv awx-postgres-15.awx.svc.cluster.local 5432
cd projects/
ls
cd awx/
ls
grep -R "Service" *.yml
sudo nano awx-postgres-svc.yaml
kubectl get pod awx-postgres-15-0 -n awx --show-labels
kubectl apply -f awx-postgres-svc.yaml
kubectl get svc -n awx awx-postgres-15
kubectl run net-debug --rm -it --image=busybox --restart=Never -- sh
sudo nano awx-postgres-svc.yaml
kubectl apply -f awx-postgres-svc.yaml
kubectl get svc -n awx awx-postgres-15
kubectl run net-debug --rm -it --image=busybox --restart=Never -- sh
sudo nano awx-postgres-svc.yaml
