@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'header'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zc_vbrk as select from zi_vbrk
inner join ZZ_KNA1 as _cust on zi_vbrk.Payer = _cust.CustomerNumber
//composition of target_data_source_name as _association_name
{
    key zi_vbrk.DocumentNumber as DocumentNumber,
    zi_vbrk.BillingDate as BillingDate,
    @Semantics.amount.currencyCode: 'Currency'
    zi_vbrk.NetValue as NetValue,
    zi_vbrk.Currency as Currency,
    zi_vbrk.Payer as Payer,
    _cust.Name as Name1
    //_association_name // Make association public
}
