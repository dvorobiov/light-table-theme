-- Daily booking revenue by carrier and retailer.
{{ config(
    materialized='incremental',
    partition_by={'field': 'booking_dttm', 'data_type': 'timestamp', 'granularity': 'day'},
    cluster_by=['carrier_code', 'retailer_code'],
    incremental_strategy='insert_overwrite'
) }}

with bookings as (
    select
        booking_id,
        booking_dttm,
        carrier_code,
        retailer_code,
        currency_code,
        gross_amount,
        commission_amount,
        cancelled_at
    from {{ ref('stg_bookings') }}
    {% if is_incremental() %}
    where booking_dttm >= (
        select date_sub(max(booking_dttm), interval 3 day) from {{ this }}
    )
    {% endif %}
),

aggregated as (
    select
        date(booking_dttm)                                       as booking_date,
        carrier_code,
        retailer_code,
        currency_code,
        count(*)                                                 as bookings,
        countif(cancelled_at is not null)                        as cancellations,
        sum(gross_amount)                                        as gross_revenue,
        sum(commission_amount)                                   as commission,
        safe_divide(sum(commission_amount), nullif(sum(gross_amount), 0)) as take_rate
    from bookings
    group by booking_date, carrier_code, retailer_code, currency_code
)

select * from aggregated
where bookings > 0
order by booking_date desc, gross_revenue desc
