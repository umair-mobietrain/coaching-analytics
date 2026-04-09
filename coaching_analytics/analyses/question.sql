
-- select * from {{source('coaching_db', 'question')}} limit 10
with question as (
select 
q.id as question_id , 
q.content as question_content , 
a.content as expected_answer,
q.observation_id
from {{source('coaching_db', 'question')}} as q
join {{source('coaching_db', 'answer')}} as a on a.question_id = q.id

)
select * from question