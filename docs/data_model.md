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



:::mermaid
flowchart TB
%% {init: {"flowchart": {"defaultRenderer": "elk"}} }%%
%%{ init: { 'flowchart': { 'curve': 'linear' } } }%%
%% basis, bumpX, bumpY, cardinal, catmullRom, linear, monotoneX, monotoneY, natural, step, stepAfter%%

    A["order_reviews"] -- order_id --- B["orders"]
    B -- customer_id --- C["customers"]
    B -- order_id --- E["order_items"] & D["order_pyments"]
    C -- zip_code_prefix --- H["geolocation"]
    E -- seller_id --- G["sellers"]
    E -- product_id --- F["products"]
    H -- zip_code_prefix --- G
:::