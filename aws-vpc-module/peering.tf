### VPC Peering: Communication Between Two VPCs

# 1. The CIDR blocks of both VPCs should not overlap.
# 2. Add the CIDR block of VPC 2 as a destination in the route table associated with the required subnets in VPC 1.
# 3. Similarly, add the CIDR block of VPC 1 as a destination in the route table associated with the required subnets in VPC 2.
# 4. Both routes should target the same VPC Peering Connection.
#
# This allows resources in both VPCs to communicate with each other.


resource "aws_vpc_peering_connection" "default" {
  count = var.is_peering_request ? 1 : 0  // condition say when vpc peering then only create when true is

  peer_vpc_id = data.aws_vpc.default.id
  vpc_id      = aws_vpc.main.id

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
  auto_accept = true

  tags = merge(
    var.vpc_peering_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}.peering-default"
    })
}


resource "aws_route" "public_peering" {
  count = var.is_peering_request ? 1 : 0
  route_table_id            = aws_route_table.public.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}


resource "aws_route" "default_peering" {
  count = var.is_peering_request ? 1 : 0
  route_table_id            = data.aws_route_table.main.id
  destination_cidr_block    = var.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}


