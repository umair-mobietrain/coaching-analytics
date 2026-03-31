
with observations as (
    select observation.id , observation.name_id , translation.content as observation_name
    from {{source('coaching_db', 'observation')}} as observation
    join {{source('coaching_db', 'i18n')}} as i18n on observation.name_id = i18n.id
    join {{source('coaching_db', 'translation')}} as translation on i18n.id = translation.i18n_id and translation.locale_id = 1
)

select * from observations

 -- for english


--select * from {{source('coaching_db', 'observation_category')}} limit 10

-- select * 
-- from {{source('coaching_db', 'category')}} limit 10