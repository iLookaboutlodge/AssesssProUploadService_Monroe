
SELECT xrStoryHeightID , * --delete
FROM [Assess50_Test].[dbo].[Buildings] where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].[BuildingDepreciation] where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT AdditionalDescription ,* --delete
FROM [Assess50_Test].[dbo].BuildPermits where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].GeneralNotes where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].LivingUnits where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].SketchedAreas where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].SFYI where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].Zoning where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].Activities where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].Properties where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].Land where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'

--select top 1 xrSpecialID from xrSpecial where Special='OAdj' order by xrSpecialID desc

SELECT * --delete
FROM [Assess50_Test].[dbo].Image where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50_Test].[dbo].Sketch where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'

--select top 1 EmployeeID from Employees where FullDescription='arlookabout' order by EmployeeID desc

return;

-----------------------------------------------------
/*
update [Assess50_Test].[ila].[ilaCAMAUpdates] set statusID=0 where propertyID='18N01E-06-1-00000-000-0004' and statusID=100
update [Assess50_Test].[ila].[ilaCAMADataUpdates] set statusID=0 where propertyID='18N01E-06-1-00000-000-0004' and statusID=100 --and TargetTable='LivingUnits'
update [Assess50_Test].[ila].[ilaCAMAMediaUpdates] set statusID=0 where propertyID='18N01E-06-1-00000-000-0004' and statusID=100

*/


/*
delete FROM [Assess50_Test].[dbo].[Buildings] where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].[BuildingDepreciation] where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].BuildPermits where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].GeneralNotes where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].LivingUnits where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].SketchedAreas where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].SFYI where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].Zoning where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].Activities where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].Properties where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].Land where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'

delete FROM [Assess50_Test].[dbo].Image where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50_Test].[dbo].Sketch where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
*/



/*
declare @return int =null
exec @return= ila.sp_ila_AllTablesUpdateV2 @parcelID=N'19N02E-18-2-SW270-002-001',@transID=60,@modifiedBy=N'OKLAHOMA_COUNTY\ARLOOKABOUT'
select @return as '@return'

declare @return int =null
exec @return= ila.sp_ila_AllTablesInsertV2 @parcelID=N'19N02E-18-2-SW270-002-001',@transID=60,@modifiedBy=N'OKLAHOMA_COUNTY\ARLOOKABOUT'
select @return as '@return'
*/


SELECT * -- delete
FROM [Assess50_Test].[ila].[ilaCAMAUpdates] where propertyID='18N01E-06-1-00000-000-0004'--'18N01E-06-1-00000-000-0004'--'18N01E-06-1-00000-000-0004' 
SELECT * -- delete
FROM [Assess50_Test].[ila].[ilaCAMADataUpdates] where propertyID='18N01E-06-1-00000-000-0004' order by TargetTable, TargetColumn
SELECT * -- delete
FROM [Assess50_Test].[ila].[ilaCAMAMediaUpdates] where propertyID='18N01E-06-1-00000-000-0004' 

SELECT * FROM [Assess50_Test].[ila].[ilaCAMADataUpdates] where propertyID='18N01E-06-1-00000-000-0004' and statusID=0 order by TargetTable, TargetColumn

--select top 1 BuildingID from Buildings where BuildingSequence='1' and PropertyID=(select top 1 ''+cast(propertyID as varchar(50))+'' from Properties where UserAccount='R200631090' order by VersionID desc) order by BuildingID desc
--
--update [Assess50_Test].[dbo].SFYI 
--set Quantity=1, AltLandUsePercent=null, OverrideValue=null,OverrideUnitPrice=null, OverrideDepreciationPercent=null, PercentComplete=null 
--		-- Length=null, Width=null, Height=null, SubjectToCapFlag=1, EffectiveYearBuilt=null, 
--where PropertyID=600049046 and CreateDate>'2023-03-15' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
