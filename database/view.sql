create or replace view user_complaint_view as
SELECT
    c.complaint_id,
    c.user_id,
    c.title,
    c.description,
    cat.name as category_name,
    st.name as status_name,
    c.priority,
    c.incident_date,
    c.location,
    o.first_name || ' ' || o.last_name as officer_assigned
from complaints c
left join category cat on c.category_id = cat.CATEGORY_ID
LEFT JOIN Status st ON c.status_id = st.status_id
LEFT JOIN Officers o ON c.officer_id = o.officer_id;