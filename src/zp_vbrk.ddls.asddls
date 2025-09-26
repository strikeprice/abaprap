@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'test'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zp_vbrk 
provider contract transactional_query
as projection on zc_vbrk
{
    key DocumentNumber,
    BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Payer
}
