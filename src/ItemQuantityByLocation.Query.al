/// <summary>
/// Read-only API query that returns every item together with its current
/// on-hand quantity per location.
///
/// The current quantity is derived from the Item Ledger Entry table: the sum
/// of the (signed) Quantity of all ledger entries for an item/location equals
/// the quantity currently on hand. This works for any item/location
/// combination and does not require Stockkeeping Units to be set up.
///
/// OData endpoint (once published):
///   /api/priority/inventory/v1.0/companies({id})/itemQuantitiesByLocation
///
/// Supports the usual API query operations, e.g.:
///   ...?$filter=itemNo eq '1000' and locationCode eq 'MAIN'
/// </summary>
query 50100 "Item Qty by Location API"
{
    Caption = 'Item Quantity by Location';
    QueryType = API;
    APIPublisher = 'priority';
    APIGroup = 'inventory';
    APIVersion = 'v1.0';
    EntityName = 'itemQuantityByLocation';
    EntitySetName = 'itemQuantitiesByLocation';
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            column(itemNo; "Item No.")
            {
                Caption = 'Item No.';
            }
            column(locationCode; "Location Code")
            {
                Caption = 'Location Code';
            }
            column(quantity; Quantity)
            {
                Caption = 'Quantity';
                Method = Sum;
            }

            dataitem(Item; Item)
            {
                DataItemLink = "No." = ItemLedgerEntry."Item No.";
                SqlJoinType = InnerJoin;

                column(itemDescription; Description)
                {
                    Caption = 'Description';
                }
                column(baseUnitOfMeasure; "Base Unit of Measure")
                {
                    Caption = 'Base Unit of Measure';
                }
            }
        }
    }
}
