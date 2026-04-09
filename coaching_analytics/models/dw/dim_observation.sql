
with observations as (
    select observation.id , observation.name_id , observation.scoring_type, translation.content as observation_name
    from {{source('coaching_db', 'observation')}} as observation
    join {{source('coaching_db', 'i18n')}} as i18n on observation.name_id = i18n.id
    join {{source('coaching_db', 'translation')}} as translation on i18n.id = translation.i18n_id and translation.locale_id = 1
)

select
{{ dbt_utils.generate_surrogate_key(['id']) }} as observation_key,
id as observation_id,
name_id as observation_name_id,
observation_name,
scoring_type
from observations