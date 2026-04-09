select
a.question_id,
o.id as observation_id ,
oc.store_id ,
case
	when a.content = 'N.A.' then null
	when o.scoring_type = 'yes/no/na' and a.content = 'Yes'  then '100'
	when o.scoring_type = 'yes/no/na' and a.content = 'No'  then '0'
	else a.content
end as score ,
a.content ,
a.created_at
from {{ source('coaching_db', 'answer') }} a
join  {{ source('coaching_db', 'question') }} q on q.id = a.question_id
join {{ source('coaching_db', 'observation') }} o on o.id = q.observation_id
join {{ source('coaching_db', 'observation_content') }} oc on oc.id  = a.observation_content_id
where oc.store_id is not null
limit 100


{{ config(
    materialized='incremental',
    unique_key=['date_key', 'store_key', 'observation_key', 'question_key', 'account_key'],
    on_schema_change='fail'
) }}

with audit_data as (
    select
    a.question_id,
    o.id as observation_id ,
    oc.store_id ,
    s.account_id,
    a.updated_at,
    date(a.updated_at) as updated_date,
    case
        when a.content = 'N.A.' then null
        when o.scoring_type = 'yes/no/na' and a.content = 'Yes'  then '100'
        when o.scoring_type = 'yes/no/na' and a.content = 'No'  then '0'
        else a.content
    end as score
    from {{ source('coaching_db', 'answer') }} a
    join  {{ source('coaching_db', 'question') }} q on q.id = a.question_id
    join {{ source('coaching_db', 'observation') }} o on o.id = q.observation_id
    join {{ source('coaching_db', 'observation_content') }} oc on oc.id  = a.observation_content_id
    join {{ source('coaching_db', 'store') }} s on s.id = oc.store_id
    where oc.store_id is not null
    {% if is_incremental() %}
        and a.updated_at > (select max(updated_at) from {{ this }})
    {% endif %}
)
select
dd.date_key,
ds.store_key,
dob.observation_key,
dq.question_key,
da.account_key,
ad.score,
ad.updated_at
from audit_data ad
join {{ ref('dim_date') }} dd on dd.date_actual = ad.updated_date
join {{ ref('dim_store') }} ds on ds.store_id = ad.store_id
join {{ ref('dim_observation') }} dob on dob.observation_id = ad.observation_id
join {{ ref('dim_question') }} dq on dq.question_id = ad.question_id
join {{ ref('dim_account') }} da on da.account_id = ad.account_id
