@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing Header'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zi_vbrk as select from zzvbrk
{
    key vbeln as DocumentNumber,
    fkdat as BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    netwr as NetValue,
    waerk as Currency,
    kunrg as Payer
}
