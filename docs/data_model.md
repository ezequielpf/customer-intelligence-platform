- orders 1:N order_items
- customers 1:N orders
- products 1:N order_items
- sellers 1:N order_items
- order_payment 1:1(?) orders

                            order_reviews
                                  |
                                  |(order_id)
                                  |
customers-----(customer_id)-----orders----(order_id)----order_payments
    |                             |
    |                             |(order_id)
    |                             |
    |(zip_code_prefix)       order_items----(product_id)----products
    |                             |
    |                             |(seller_id)
    |                             |
geolocation--(zip_code_prefix)--sellers

