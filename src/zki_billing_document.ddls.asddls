@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing Document'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zki_billing_document as select from zik_header
composition[1..*] of zik_billing_child as _Item
{
 key DocumentNumber,
 BillingDate,
 @Semantics.amount.currencyCode: 'Currency'
 NetValue,
 Currency,
 Name,
 Country,   
    _Item // Make association public
}
