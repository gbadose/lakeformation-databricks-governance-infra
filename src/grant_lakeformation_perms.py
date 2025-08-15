import boto3

lakeformation = boto3.client('lakeformation')


def grant_select_on_table(principal_arn, db_name, table_name):
    response = lakeformation.grant_permissions(
        Principal={'DataLakePrincipalIdentifier': principal_arn},
        Resource={
            'Table': {
                'DatabaseName': db_name,
                'Name': table_name
            }
        },
        Permissions=['SELECT'],
        PermissionsWithGrantOption=[]
    )
    print("Granted SELECT to", principal_arn, "on", table_name)


# Example usage: replace with actual role ARNs, db and table names
grant_select_on_table(
    principal_arn='arn:aws:iam::123456789012:role/LFDataAnalystRole',
    db_name='company_lake',
    table_name='transactions'
)
