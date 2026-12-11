
CREATE PROCEDURE pr1
@store_id int,
@numberOfStaffs int output
as 
BEGIN
SET @numberOfStaffs = (
        select count(*)  
        from staffs s
        WHERE s.store_id = @store_id
)
 END


