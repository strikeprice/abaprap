@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing Item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zik_billing_child as select from zik_item
association to parent zki_billing_document as _Header on $projection.DocumentNumber = _Header.DocumentNumber
{
    key DocumentNumber,
    key Item,
    Material,
    Description,
    @Semantics.quantity.unitOfMeasure: 'UoM'
    Quantity,
    UoM,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    UoMText,
    _Header
}
