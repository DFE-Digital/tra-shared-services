targetScope = 'tenant'

extension microsoftGraphV1

import { ApplicationConfig } from '../types.bicep'

param application ApplicationConfig

// Resolve the requested identifier URI.
//
// Custom URI:
//   Use the supplied value.
//
// Default URI:
//   Use api://<Application ID> when the ID is known.
//
// Initial deployment:
//   Leave unset until the generated ID is available.

var identifierUri = !empty(application.?identifierUri ?? '')
  ? application.identifierUri!
  : !empty(application.?applicationId ?? '')
    ? 'api://${application.applicationId!}'
    : ''

resource appRegistration 'Microsoft.Graph/applications@v1.0' = {
  uniqueName: application.name
  displayName: application.name

  identifierUris: empty(identifierUri)
    ? []
    : [
        identifierUri
      ]

  appRoles: [
    for role in (application.?appRoles ?? []): {
      id: role.id
      value: role.value
      displayName: role.displayName
      description: role.description
      allowedMemberTypes: role.?allowedMemberTypes ?? [
        'Application'
      ]
      isEnabled: role.?isEnabled ?? true
    }
  ]

  requiredResourceAccess: [
    for permission in (application.?apiPermissions ?? []): {
      resourceAppId: permission.resourceAppId
      resourceAccess: [
        for access in permission.resourceAccess: {
          id: access.id
          type: access.type
        }
      ]
    }
  ]
}

resource enterpriseApplication 'Microsoft.Graph/servicePrincipals@v1.0' = {
  appId: appRegistration.appId
  accountEnabled: application.?accountEnabled ?? true
}

output applicationId string = appRegistration.appId

output applicationObjectId string = appRegistration.id

output servicePrincipalObjectId string = enterpriseApplication.id

output identifierUri string = identifierUri
