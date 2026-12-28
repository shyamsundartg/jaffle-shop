with

customers as (
    select * from {{ ref('customers') }}
),

orders as (
    select * from {{ ref('orders') }}
),

locations as (
    select * from {{ ref('locations') }}
)

select
    customers.customer_id,
    customers.customer_name,
    locations.location_name as home_store,
    count(orders.order_id) as order_count,
    sum(orders.order_total) as lifetime_value

from customers
join orders on orders.customer_id = customers.customer_id
join locations on locations.location_id = orders.location_id
group by 1, 2, 3
