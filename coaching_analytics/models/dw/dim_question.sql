
with question as (
select 
q.id as question_id , 
q.content as question_content , 
q.observation_id
from {{source('coaching_db', 'question')}} as q
)
select 
{{ dbt_utils.generate_surrogate_key(['question_id']) }} as question_key,
question_id,
question_content,
observation_id
from question