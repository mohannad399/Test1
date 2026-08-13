# Item Quantity by Location API (Dynamics 365 Business Central)

A small AL extension that exposes **custom read-only APIs** returning the list of
items together with their **current on-hand quantity per location**.

Two complementary APIs are provided so you can pick the one that fits your
integration and data setup.

## 1. Query-based API (recommended)

`query 50100 "Item Qty by Location API"` — `src/ItemQuantityByLocation.Query.al`

Aggregates the signed `Quantity` of all **Item Ledger Entries** grouped by item
and location. The sum of those entries equals the quantity currently on hand, so
this works for **any** item/location combination and needs no extra master-data
setup.

**Endpoint**

```
GET /api/priority/inventory/v1.0/companies({companyId})/itemQuantitiesByLocation
```

**Response fields**

| Field                | Source                              |
| -------------------- | ----------------------------------- |
| `itemNo`             | Item Ledger Entry."Item No."        |
| `locationCode`       | Item Ledger Entry."Location Code"   |
| `quantity`           | SUM(Item Ledger Entry.Quantity)     |
| `itemDescription`    | Item.Description                    |
| `baseUnitOfMeasure`  | Item."Base Unit of Measure"         |

**Example — on-hand of one item at one location**

```
GET .../itemQuantitiesByLocation?$filter=itemNo eq '1000' and locationCode eq 'MAIN'
```

## 2. Page-based API (alternative)

`page 50100 "Item Loc. Inventory API"` — `src/ItemQuantityByLocation.Page.al`

Sourced from the **Stockkeeping Unit** table, using its `Inventory` FlowField to
resolve the current quantity per item / location / variant. Returns one entity
record per SKU, with `SystemId` as the key — handy for clients that expect a
classic page API (ETags, `$expand`, per-record keys).

> Only returns rows for item/location combinations that have a Stockkeeping Unit
> card. If SKUs are not maintained, use the query-based API above.

**Endpoint**

```
GET /api/priority/inventory/v1.0/companies({companyId})/itemLocationInventories
```

**Response fields**: `id`, `itemNo`, `itemDescription`, `locationCode`,
`variantCode`, `quantity`.

## Building & publishing

1. Open the folder in **VS Code** with the **AL Language** extension installed.
2. Adjust `app.json` (`platform` / `application` versions, object `idRanges`,
   publisher) to match your environment if needed.
3. Press **Ctrl+F5** (or run *AL: Publish*) to compile and deploy to your
   Business Central sandbox/tenant.
4. Get your company id from `.../api/v2.0/companies`, then call either endpoint
   above. All requests require standard Business Central API authentication
   (OAuth 2.0).

## Notes

- Both APIs are **read-only** (`DataAccessIntent = ReadOnly` / no insert, modify
  or delete), so they are safe for reporting and outbound integrations.
- Object IDs `50100` sit in the per-tenant extension range; change them in
  `app.json`'s `idRanges` and the object declarations if they collide with other
  extensions.
