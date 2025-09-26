@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection for billing header'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zc_billing_header 
provider contract transactional_query
as projection on zi_billing_document
{
    key DocumentNumber,
    BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Payer
}
