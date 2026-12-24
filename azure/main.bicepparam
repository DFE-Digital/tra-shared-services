using './main.bicep'

param applications = [
  {
    name: 'my-api-development'

    appRoles: [
      {
        id: '11111111-1111-4111-8111-111111111111'
        value: 'Reader'
        displayName: 'Reader'
        description: 'Read-only access'
        allowedMemberTypes: [
          'Application'
        ]
      }
      {
        id: '22222222-2222-4222-8222-222222222222'
        value: 'Writer'
        displayName: 'Writer'
        description: 'Read and write access'
        allowedMemberTypes: [
          'Application'
        ]
      }
    ]

    apiPermissions: [
      {
        resourceAppId: '00000003-0000-0000-c000-000000000000'
        resourceAccess: [
          {
            // Microsoft Graph User.Read
            id: 'e1fe6dd8-ba31-4d61-89e7-88639da4683d'
            type: 'Scope'
          }
        ]
      }
    ]
  }

  {
    name: 'my-api-production'

    // Replace with a URI permitted by your Entra tenant.
    identifierUri: 'https://contoso.com/my-api'

    appRoles: [
      {
        id: '33333333-3333-4333-8333-333333333333'
        value: 'Administrator'
        displayName: 'Administrator'
        description: 'Administrative access'
        allowedMemberTypes: [
          'Application'
        ]
      }
    ]

    apiPermissions: [
      {
        resourceAppId: '00000003-0000-0000-c000-000000000000'
        resourceAccess: [
          {
            // Microsoft Graph User.Read.All
            id: 'df021288-bdef-4463-88db-98f22de89214'
            type: 'Role'
          }
        ]
      }
    ]
  }

  {
    name: 'my-background-worker'

    accountEnabled: true
  }
]
