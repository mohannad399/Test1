/// <summary>
/// Read-only page-based API that returns items and their current inventory
/// quantity per location, one entity record per item / location / variant.
///
/// It is sourced from the Stockkeeping Unit table, whose "Inventory" FlowField
/// resolves the current on-hand quantity for that specific item, location and
/// variant combination. Use this API when you want a classic page-style API
/// entity (per-record rows, ETags, $expand support).
///
/// NOTE: a record is only returned for item/location combinations that have a
/// Stockkeeping Unit card. If SKUs are not maintained in the database, use the
/// query-based API (query 50100 "Item Qty by Location API") instead, which
/// aggregates directly from Item Ledger Entries and needs no SKU setup.
///
/// OData endpoint (once published):
///   /api/priority/inventory/v1.0/companies({id})/itemLocationInventories
/// </summary>
page 50100 "Item Loc. Inventory API"
{
    Caption = 'Item Location Inventory';
    PageType = API;
    APIPublisher = 'priority';
    APIGroup = 'inventory';
    APIVersion = 'v1.0';
    EntityName = 'itemLocationInventory';
    EntitySetName = 'itemLocationInventories';
    SourceTable = "Stockkeeping Unit";
    DelayedInsert = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(itemDescription; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                }
                field(quantity; Rec.Inventory)
                {
                    Caption = 'Quantity';
                }
            }
        }
    }
}
