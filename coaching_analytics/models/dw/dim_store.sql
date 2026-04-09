


with store as (
    select
        distinct 
        id as store_id,
        slug as store_slug,
        account_id as account_id
    from {{source('coaching_db', 'store')}}
    where store_id is not null
)

select
 {{ dbt_utils.generate_surrogate_key(['store_id' , 'account_id']) }} as store_key,
    store_id,
    store_slug,
    account_id
from store