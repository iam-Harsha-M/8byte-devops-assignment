resource "aws_iam_role" "cluster" {
  name = "${var.project_name}-${var.environment}-eks-cluster-role"
  assume_role_policy = jsonencode({ Version = "2012-10-17", Statement = [{ Effect = "Allow", Principal = { Service = "eks.amazonaws.com" }, Action = "sts:AssumeRole" }] })
}
resource "aws_iam_role_policy_attachment" "cluster_policy" { role = aws_iam_role.cluster.name; policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy" }
resource "aws_iam_role" "nodes" {
  name = "${var.project_name}-${var.environment}-eks-node-role"
  assume_role_policy = jsonencode({ Version = "2012-10-17", Statement = [{ Effect = "Allow", Principal = { Service = "ec2.amazonaws.com" }, Action = "sts:AssumeRole" }] })
}
resource "aws_iam_role_policy_attachment" "worker" { role = aws_iam_role.nodes.name; policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy" }
resource "aws_iam_role_policy_attachment" "cni" { role = aws_iam_role.nodes.name; policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy" }
resource "aws_iam_role_policy_attachment" "ecr" { role = aws_iam_role.nodes.name; policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly" }
resource "aws_eks_cluster" "main" {
  name = "${var.project_name}-${var.environment}-eks"
  role_arn = aws_iam_role.cluster.arn
  version = "1.30"
  vpc_config { subnet_ids = var.private_subnet_ids }
  depends_on = [aws_iam_role_policy_attachment.cluster_policy]
}
resource "aws_eks_node_group" "main" {
  cluster_name = aws_eks_cluster.main.name
  node_group_name = "default"
  node_role_arn = aws_iam_role.nodes.arn
  subnet_ids = var.private_subnet_ids
  instance_types = ["t3.medium"]
  scaling_config { desired_size = 2; min_size = 1; max_size = 4 }
  depends_on = [aws_iam_role_policy_attachment.worker, aws_iam_role_policy_attachment.cni, aws_iam_role_policy_attachment.ecr]
}
