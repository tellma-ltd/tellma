CREATE PROCEDURE dal.CourseSections_Parent__Update
AS
DECLARE @ServicesRevenuesId  INT = dal.fn_ResourceDefinitionCode__Id(N'ServicesRevenues'); 

UPDATE dbo.Resources 
SET [Resource1Id] = [Id] 
WHERE definitionId = @ServicesRevenuesId
AND [Id] <> 0
AND [Resource1Id] IS NULL
AND IsActive =1;
GO