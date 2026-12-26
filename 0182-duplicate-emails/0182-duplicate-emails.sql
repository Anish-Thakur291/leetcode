# Write your MySQL query statement below
with mail as(
    select email, count(*) as ct
    from Person 
    group by email
)
select email from mail
where mail.ct>1;