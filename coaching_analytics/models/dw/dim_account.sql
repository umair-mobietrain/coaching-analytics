
with account as (
    select
        id as account_id
    from {{ source('coaching_db', 'account') }}
    where deleted_at is null
)

select 
{{ dbt_utils.generate_surrogate_key(['account_id']) }} as account_key,
account_id
from account