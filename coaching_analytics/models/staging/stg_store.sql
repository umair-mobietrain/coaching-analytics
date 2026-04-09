select
    id as store_id,
    account_id
from {{ source('coaching_db', 'store') }}
