@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Item Projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity zc_billing_child 
as projection on zik_billing_child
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
    /* Associations */
   _Header : redirected to parent zc_billing_document
}
