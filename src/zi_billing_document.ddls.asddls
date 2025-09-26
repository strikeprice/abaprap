@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing Header'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity zi_billing_document as select from zi_vbrk
//composition of target_data_source_name as _association_name
{
key DocumentNumber,
BillingDate,
@Semantics.amount.currencyCode: 'Currency'
NetValue,
Currency,
Payer
}
