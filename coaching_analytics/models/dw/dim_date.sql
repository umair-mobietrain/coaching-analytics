with date_spine as (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="cast('2022-01-01' as date)",
        end_date="cast('2026-12-31' as date)"
    ) }}
)

select
    cast(strftime('%Y%m%d', date_day) as integer)       as date_key,
    date_day                                             as date_actual,
    year(date_day)                                       as year,
    quarter(date_day)                                    as quarter,
    month(date_day)                                      as month_number,
    strftime('%B', date_day)                             as month_name,
    strftime('%b', date_day)                             as month_short_name,
    --isoweek(date_day)                                    as iso_week_number,
    day(date_day)                                        as day_of_month,
    dayofyear(date_day)                                  as day_of_year,
    isodow(date_day)                                     as day_of_week,     -- 1=Monday, 7=Sunday
    strftime('%A', date_day)                             as day_name,
    strftime('%a', date_day)                             as day_short_name,
    isodow(date_day) >= 6                                as is_weekend,
    isodow(date_day) < 6                                 as is_weekday,
    date_trunc('month', date_day)                        as first_day_of_month,
    last_day(date_day)                                   as last_day_of_month,
    date_trunc('quarter', date_day)                      as first_day_of_quarter,
    date_trunc('year', date_day)                         as first_day_of_year
from date_spine
