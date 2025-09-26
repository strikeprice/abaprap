@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing Item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zi_vbrp as select from zvbrp
{
    key vbeln as DocumentNumber,
    key posnr as Item,
    matnr as Material,
    arktx as Description,
    @Semantics.quantity.unitOfMeasure: 'UoM'
    fkimg as Quantity,
    meins as UoM,
    @Semantics.amount.currencyCode: 'Currency'
    netwr as NetValue,
    cast('INR' as abap.cuky) as Currency
}
