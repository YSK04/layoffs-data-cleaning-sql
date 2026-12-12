use layoffs_project;

select *
from layoffs;

create table `layoffs2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int default null,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int default null,
  `row_num` int
) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;

insert into layoffs2
select
  trim(company) as company,
  location,
  case
    when industry = '' or industry is null then null
    when industry like 'crypto%' then 'crypto'
    else industry
  end as industry,
  total_laid_off,
  percentage_laid_off,
  `date`,
  stage,
  case
    when country like 'united states%' then 'united states'
    else country
  end as country,
  funds_raised_millions,
  row_number() over (
    partition by company, location, industry, total_laid_off, percentage_laid_off,
      `date`, stage, country, funds_raised_millions
  ) as row_num
from layoffs;

update layoffs2 t1
join layoffs2 t2
on t1.company = t2.company
set t1.industry = t2.industry
where (t1.industry is null or t1.industry = '')
and t2.industry is not null
and t2.industry != '';

delete
from layoffs2
where row_num > 1;

update layoffs2
set `date` = str_to_date(`date`, '%m/%d/%Y')
where `date` != '' and `date` is not null;

alter table layoffs2
modify `date` date;

delete
from layoffs2
where percentage_laid_off is null
and total_laid_off is null;

alter table layoffs2
drop column row_num;

select *
from layoffs2;
