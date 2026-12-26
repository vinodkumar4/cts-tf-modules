data "aws_partition" "current" {
}

resource "aws_iam_role" "log_role" {
  name_prefix = local.name_prefix

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "vpc-flow-logs.${data.aws_partition.current.dns_suffix}"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF
}

resource "aws_iam_role_policy" "log_role_policy" {
  name_prefix = local.name_prefix
  role        = aws_iam_role.log_role.id

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogGroups",
        "logs:DescribeLogStreams"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ]
}
EOF
}

resource "aws_cloudwatch_log_group" "log_group" {
  name_prefix = local.name_prefix
}

resource "aws_flow_log" "vpc" {
  log_destination = aws_cloudwatch_log_group.log_group.arn
  iam_role_arn    = aws_iam_role.log_role.arn
  vpc_id          = var.vpc_id
  traffic_type    = var.traffic_type
}
