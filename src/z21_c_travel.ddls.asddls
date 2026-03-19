@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Flight Travel'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity Z21_C_Travel
  provider contract transactional_query
  as projection on Z21_R_Travel
{
  key AgencyId,
  key TravelId,
      @Search.defaultSearchElement: true
      Description,
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [
            { entity: { name: '/DMO/I_Customer_StdVH',
                        element: 'CustomerID' } } ]
      CustomerId,
      BeginDate,
      EndDate,
      @EndUserText.label: 'Duration (days)'
      Duration,
      Status,
      ChangedAt,
      ChangedBy,
      LocChangedAt,
      _TravelItem : redirected to composition child Z21_C_TravelItem
}
