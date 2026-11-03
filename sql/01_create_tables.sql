create table if not exists customers_raw (
    customer_id varchar(50),
    customer_unique_id varchar(50),
    customer_zip_code_prefix integer,
    customer_city varchar(50),
    customer_state varchar(2)
);


create table if not exists geolocation_raw (
    geolocation_zip_code_prefix integer,
    geolocation_lat real,
    geolocation_lng real,
    geolocation_city varchar(30),
    geolocation_state varchar(2)
);


create table if not exists order_items_raw (
    order_id varchar(50),
    order_item_id integer,
    product_id varchar(50),
    seller_id varchar(50),
    shipping_limit_date timestamp,
    price numeric(10,2),
    freight_value numeric(10,2)
);


create table if not exists order_payments_raw (
    order_id varchar(50),
    payment_sequential integer,
    payment_type varchar(30),
    payment_installments integer,
    payment_value numeric(10,2)
);


create table if not exists order_reviews_raw (
    review_id varchar(50),
    order_id varchar(50),
    review_score integer,
    review_comment_title varchar(50),
    review_comment_message text,
    review_creation_date timestamp,
    review_answer_timestamp timestamp
);


create table if not exists orders_raw (
    order_id varchar(50),
    customer_id varchar(50),
    order_status varchar(30),
    order_purchase_timestamp timestamp,
    order_approved_at timestamp,
    order_delivered_carrier_date timestamp,
    order_delivered_customer_date timestamp,
    order_estimated_delivery_date timestamp
);


create table if not exists products_raw (
    product_id varchar(50),
    product_category_name varchar(50),
    product_name_lenght integer,
    product_description_lenght integer,
    product_photos_qty integer,
    product_weight_g integer,
    product_length_cm integer,
    product_height_cm integer,
    product_width_cm integer
);


create table if not exists sellers_raw (
    seller_id varchar(50),
    seller_zip_code_prefix integer,
    seller_city varchar(50),
    seller_state varchar(2)
);


create table if not exists product_category_name_translation_raw (
    product_category_name varchar(50),
    product_category_name_english varchar(50)
)