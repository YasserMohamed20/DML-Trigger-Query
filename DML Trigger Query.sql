--=============================DML Trigger =================================
--============================= Trigger ========================
--==============================================================
--==>>> Example[1]-- Create Trigger on Table Student
go
create or alter Trigger TSayToWellcomeNewStudent
on Student
with Encryption
After Insert
as
print 'Insert New Student Successfully'

insert into Student(St_Id,St_Fname,St_Address,St_Age)
values(20,'Maryomaa','Cairo',17)
--==>>> Example[2]-- when an update on Table student Occuered Return Time of Modification and user
go
Create or Alter Trigger ReturnUpdateByUserNameAndDateOfUpdate
on Student
with encryption
After Update
As
select sUser_NAme()[the Student Updated By],GETDATE()[Date of Update]

update Student
set St_Age=30
where St_Id=20
--===========================================================================
--= using instead of to prevent any action(insert,update,delete) on Table 
-- and using RaisError() to show Message error
go
create or alter trigger PreventDeleteFromTableStudent 
on Student 
with encryption
instead of Delete
As
 RaisError('You Can note Delete from this table',15,1)

 Delete 
 from Student
 where St_Id=20

 --===============================================================
 --= Disable , enable Trigger
 --=Stop Trigger
 disable Trigger [PreventDeleteFromTableStudent]
 on Student
 --= On Trigger
  Enable Trigger [PreventDeleteFromTableStudent]
 on Student
 --===============================================================
 --=============== DML Trigger [Inserted , Deleted] Table
 --Create inside Trigger
 go
 create or Alter Trigger AuditOnCourse
 on Course
 with Encryption
 After Update
 AS
    print 'is inserted Table '
    Select* FRom inserted
	 print 'is deleted Table '
    Select* From deleted
update Course
set Crs_Name='HTML'
where Crs_Id=100
--========= Example[1] ================
 ---==> Prevent Delete On Topic Table
 -- And Display Message for User that he/ she can not delete from Topic Table
 -- Message 'you can not delete Topic with id ={} and name{}'
 go
 Create or Alter Trigger DisableDeleteFromTopicTable
 on Topic
 with Encryption
 instead of Delete
 As
 Select CONCAT_WS(' ','you can not delete Topic',(Select Top_Id from deleted),'And Name',(Select Top_Name from Deleted));

 delete from Topic
 where Top_Id=1

 --========= Example[2] ================ 
-- prevent delete from Table course  if Day is Saturday
go
Create or alter Trigger DisableDeleteFromCourse
on Course
with encryption
instead of Delete
As
    if(DATENAME(WEEKDAY,GETDATE())!='Saturday')
	   Delete From Course
	   where Crs_Id=(Select Crs_Id from deleted)
	   else
	    print 'You Can not Delete Course on  Saturday'

Delete from Course
where Crs_Id=1200

--====================================================================