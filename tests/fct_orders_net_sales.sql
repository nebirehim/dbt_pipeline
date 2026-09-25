select
    *
from
    {{ ref('fct_orders') }}
where
    net_item_sales_amount < 0
    or net_item_sales_amount > gross_item_sales_amount
    or net_item_sales_amount != gross_item_sales_amount + item_discount_amount
