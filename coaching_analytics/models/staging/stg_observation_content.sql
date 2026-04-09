select
    id,
    store_id
from {{ source('coaching_db', 'observation_content') }}
where store_id is not null
