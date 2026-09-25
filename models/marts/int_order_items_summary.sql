select 
    order_key,
    sum(extended_price) as gross_item_sales_amount,
    sum(item_discount_amount) as item_discount_amount,
    sum(net_item_sales_amount) as net_item_sales_amount
from
    {{ ref('int_order_items') }}
group by
    order_key
