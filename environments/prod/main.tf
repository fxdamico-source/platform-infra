data "aws_eks_cluster" "existing" {
  name = "quote-cluster"
}

data "aws_eks_cluster_auth" "existing" {
  name = data.aws_eks_cluster.existing.name
}

output "cluster_endpoint" {
  value = data.aws_eks_cluster.existing.endpoint
}

output "cluster_version" {
  value = data.aws_eks_cluster.existing.version
}

resource "aws_eks_cluster" "main" {
  name     = "quote-cluster"
  role_arn = "arn:aws:iam::660622824083:role/eksctl-quote-cluster-cluster-ServiceRole-pHzpDMvPodx2"
  version  = "1.34"
  bootstrap_self_managed_addons = false
  access_config {
    authentication_mode                         = "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = true
  }

  kubernetes_network_config {
    ip_family         = "ipv4"
    service_ipv4_cidr = "10.100.0.0/16"
  }

  upgrade_policy {
    support_type = "EXTENDED"
  }

  tags = {
    Name                                        = "eksctl-quote-cluster-cluster/ControlPlane"
    "alpha.eksctl.io/cluster-name"              = "quote-cluster"
    "alpha.eksctl.io/cluster-oidc-enabled"      = "true"
    "alpha.eksctl.io/eksctl-version"            = "0.223.0"
    "eksctl.cluster.k8s.io/v1alpha1/cluster-name" = "quote-cluster"
  }

  vpc_config {
    subnet_ids         = [
                "subnet-0770bf2e360a3412b",
                "subnet-0d8886163a3e6549b",
                "subnet-09b31cc3415f328e8",
                "subnet-04673b3f707b15545",
                "subnet-029218ddf2548c3d4",
                "subnet-0d65f496b8aa75ddc"
            ]
    security_group_ids = ["sg-0250e034d232b4427"]
  }

  lifecycle {
    prevent_destroy = true
  }
}