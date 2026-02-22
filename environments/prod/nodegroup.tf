resource "aws_eks_node_group" "small_workers" {
  cluster_name    = "quote-cluster"
  node_group_name = "small-workers"
  node_role_arn   = "arn:aws:iam::660622824083:role/eksctl-quote-cluster-nodegroup-sma-NodeInstanceRole-nwBXGlXNfN2k"

  subnet_ids = [
    "subnet-0770bf2e360a3412b",
    "subnet-09b31cc3415f328e8",
    "subnet-0d8886163a3e6549b",
  ]

  ami_type      = "AL2023_x86_64_STANDARD"
  capacity_type = "ON_DEMAND"
  disk_size     = 0

  instance_types = [
    "t3.small",
  ]

  version = "1.34"

  labels = {
    "alpha.eksctl.io/cluster-name"   = "quote-cluster"
    "alpha.eksctl.io/nodegroup-name" = "small-workers"
  }

  tags = {
    "alpha.eksctl.io/cluster-name"                = "quote-cluster"
    "alpha.eksctl.io/eksctl-version"              = "0.223.0"
    "alpha.eksctl.io/nodegroup-name"              = "small-workers"
    "alpha.eksctl.io/nodegroup-type"              = "managed"
    "eksctl.cluster.k8s.io/v1alpha1/cluster-name" = "quote-cluster"
  }

  launch_template {
    id      = "lt-0d32c203b77f2a711"
    version = "1"
  }

  scaling_config {
    desired_size = 2
    max_size     = 2
    min_size     = 2
  }

  update_config {
    max_unavailable            = 1
  }

  lifecycle {
    prevent_destroy = true
  }
}