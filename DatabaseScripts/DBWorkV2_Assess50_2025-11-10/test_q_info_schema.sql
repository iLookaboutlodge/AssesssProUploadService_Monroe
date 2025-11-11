--SELECT * FROM INFORMATION_SCHEMA.TABLES where table_name = 'ilaCAMADataUpdates'

--select * from [ila].[ilaTableDefaults]


EXEC [dbo].[GetPropertyNewConstruction_List] '1168491', 2025, 1, 1 



SELECT table_schema +'.'+ table_name FROM [Assess50MonroeTest].INFORMATION_SCHEMA.TABLES 
except
SELECT table_schema +'.'+ table_name FROM [Assess50Monroe].INFORMATION_SCHEMA.TABLES 


SELECT specific_schema +'.'+ ROUTINE_NAME FROM [Assess50MonroeTest].INFORMATION_SCHEMA.ROUTINES 
except
SELECT specific_schema +'.'+ ROUTINE_NAME FROM [Assess50Monroe].INFORMATION_SCHEMA.ROUTINES 



SELECT * FROM [Assess50Monroe].INFORMATION_SCHEMA.ROUTINES where routine_name = 'sp_ila_AllTablesDeleteV2'
SELECT * FROM [Assess50Monroe].INFORMATION_SCHEMA.ROUTINES where routine_name = 'KVParser'
