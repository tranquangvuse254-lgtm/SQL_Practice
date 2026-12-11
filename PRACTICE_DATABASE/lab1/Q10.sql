update st
set st.quantity = 30
from stocks st
join products p on p.product_id = st.product_id
where p.category_name = 'Cruisers Bicycles' and st.store_id = 1


