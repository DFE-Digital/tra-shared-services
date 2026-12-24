@export()
type AppRole = {
  @description('Stable GUID identifying the application role.')
  id: string

  @minLength(1)
  value: string

  @minLength(1)
  displayName: string

  @minLength(1)
  description: string

  allowedMemberTypes: ('Application' | 'User')[]?

  isEnabled: bool?
}

@export()
type ApiPermission = {
  @description('Permission GUID exposed by the target API.')
  id: string

  @description('Role = application, Scope = delegated.')
  type: 'Role' | 'Scope'
}

@export()
type ApiResourceAccess = {
  @description('Application ID of the target API.')
  resourceAppId: string

  @minLength(1)
  resourceAccess: ApiPermission[]
}

@export()
type ApplicationConfig = {
  @description('Stable unique application name.')
  @minLength(1)
  name: string

  @description('Optional custom Application ID URI.')
  identifierUri: string?

  @description('Generated client ID, supplied on subsequent deployments.')
  applicationId: string?

  @description('Roles exposed by this application.')
  appRoles: AppRole[]?

  @description('API permissions requested by this application.')
  apiPermissions: ApiResourceAccess[]?

  @description('Whether the Enterprise Application is enabled.')
  accountEnabled: bool?
}
