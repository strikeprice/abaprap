@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'header'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zc_billing_document 
provider contract transactional_query
as projection on zki_billing_document
{
    key DocumentNumber,
    BillingDate,
     @Semantics.amount.currencyCode: 'Currency'
    NetValue,
    Currency,
    Name,
    Country,
    /* Associations */
    _Item : redirected to composition child zc_billing_child
}
