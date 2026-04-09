select
    id,
    question_id,
    observation_content_id,
    content,
    updated_at
from {{ source('coaching_db', 'answer') }}
