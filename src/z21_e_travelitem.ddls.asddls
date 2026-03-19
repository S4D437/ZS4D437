@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Extension for Travel Items'
@Metadata.ignorePropagatedAnnotations: true
@AbapCatalog.extensibility: {
     extensible: true,
     allowNewDatasources: false,
     dataSources: [ 'Item' ],
     elementSuffix: 'Z21'
}
define view entity Z21_E_TravelItem
  as select from z21_tritem as Item
{
  key item_uuid as ItemUuid
}
