{{ config(materialized='table') }}

with audit_data as (
    select
        a.question_id,
        oc.store_id,
        s.account_id,
        a.updated_at,
        date(a.updated_at) as updated_date,
        a.content
    from {{ ref('stg_answer') }} a
    join {{ ref('stg_observation_content') }} oc on oc.id = a.observation_content_id
    join {{ ref('stg_store') }}             s  on s.store_id = oc.store_id
)
select
    dd.date_key,
    ds.store_key,
    dob.observation_key,
    dq.question_key,
    da.account_key,
    case
        when ad.content = 'N.A.' then null
        when dob.scoring_type = 'yes/no/na' and ad.content = 'Yes' then '100'
        when dob.scoring_type = 'yes/no/na' and ad.content = 'No'  then '0'
        else ad.content
    end as score,
    ad.updated_at
from audit_data ad
join {{ ref('dim_date') }}        dd  on dd.date_actual     = ad.updated_date
join {{ ref('dim_store') }}       ds  on ds.store_id        = ad.store_id
join {{ ref('dim_question') }}    dq  on dq.question_id     = ad.question_id
join {{ ref('dim_observation') }} dob on dob.observation_id = dq.observation_id
join {{ ref('dim_account') }}     da  on da.account_id      = ad.account_id
