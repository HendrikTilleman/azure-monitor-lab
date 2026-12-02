targetScope = 'resourceGroup'

@description('Object ID of the health model system-assigned managed identity.')
param principalId string

@description('Full resource ID of the built-in role definition.')
param roleDefinitionId string

resource assignment 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(resourceGroup().id, principalId, roleDefinitionId)
  properties: {
    principalId: principalId
    principalType: 'ServicePrincipal'
    roleDefinitionId: roleDefinitionId
  }
}
