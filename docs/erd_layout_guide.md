# ERD Layout Guide (draw.io)

Use this layout to create a clean star-schema style diagram centered on the analytical fact table.

## Canvas Setup
- Orientation: Landscape
- Suggested canvas: 1600 x 1000
- Grid: On
- Spacing between boxes: 120-180 px

## Table Placement (Exact Order)
1. Place `fact_order_master` at the center of the canvas.
2. Place `customers` to the left of `fact_order_master`.
3. Place `order_items` to the right of `fact_order_master`.
4. Place `order_payments` at the upper-right of `fact_order_master`.
5. Place `order_reviews` at the lower-right of `fact_order_master`.
6. Place `products` to the right of `order_items`.
7. Place `sellers` below `products`.

## Connector Rules
- Draw connectors from `fact_order_master.order_id` to:
  - `order_items.order_id`
  - `order_payments.order_id`
  - `order_reviews.order_id`
- Draw connector from `fact_order_master.customer_id` to `customers.customer_id`.
- Draw connectors from `order_items` to dimensions:
  - `order_items.product_id` -> `products.product_id`
  - `order_items.seller_id` -> `sellers.seller_id`

## Styling Recommendations
- Fact table color: darker neutral tone
- Dimension table color: lighter neutral tone
- Use consistent headers and field font size
- Keep connector lines straight or right-angle, avoid crossing when possible

## Export
- Export PNG to `docs/erd.png` for README rendering.
