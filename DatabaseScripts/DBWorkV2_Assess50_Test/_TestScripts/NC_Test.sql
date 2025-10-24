

--exec Assess50.dbo.NCDataTablesCopy @YearID=2023,@DestinationDatabase=N'Assess50NC',@PropertyID=2426,@FilterString=N'',@xrCustomerID=1,@overrideNC=1,@NCYearID=2023
--exec Assess50NC.dbo.GetRevalFactors_List @PropertyID=2426,@YearID=2023,@ActiveFlag=1
--exec Assess50.dbo.GetPropertyNewConstruction_List @xrCustomerID=1,@PropertyID=2426,@YearID=2023,@ActiveFlag=1

SELECT * -- delete
FROM [Assess50].[dbo].[PropertyNewConstruction] where PropertyID=2426 order by 1 desc


SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAUpdates] where propertyID='R267151005' 
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMADataUpdates] where propertyID='R267151005' order by TargetTable, TargetColumn
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] where propertyID='R267151005' 



SELECT * --delete
FROM [Assess50].[dbo].[Buildings] where PropertyID=2426 and CreateDate>'2022-10-01'-- and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].[BuildingDepreciation] where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].BuildPermits where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].GeneralNotes where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].LivingUnits where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].SketchedAreas where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].SFYI where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].Zoning where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].Activities where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].Properties where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].Land where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'

--select top 1 xrSpecialID from xrSpecial where Special='OAdj' order by xrSpecialID desc

SELECT * --delete
FROM [Assess50].[dbo].Image where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT * --delete
FROM [Assess50].[dbo].Sketch where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'

/*
delete FROM [Assess50].[dbo].[Buildings] where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].[BuildingDepreciation] where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].BuildPermits where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].GeneralNotes where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].LivingUnits where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].SketchedAreas where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].SFYI where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].Zoning where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].Activities where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].Properties where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].Land where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'

delete FROM [Assess50].[dbo].Image where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'
delete FROM [Assess50].[dbo].Sketch where PropertyID=2426 and CreateDate>'2022-10-01' --and CreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT'

delete FROM [Assess50].[ila].[ilaCAMAUpdates] where propertyID='R267151005' 
delete FROM [Assess50].[ila].[ilaCAMADataUpdates] where propertyID='R267151005' 
delete FROM [Assess50].[ila].[ilaCAMAMediaUpdates] where propertyID='R267151005' 
*/














SELECT * --delete
FROM [Assess50NC].[dbo].[Buildings] where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].[BuildingDepreciation] where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].BuildPermits where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].GeneralNotes where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].LivingUnits where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].SketchedAreas where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].SFYI where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].Zoning where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].Activities where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].Properties where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].Land where PropertyID=2426 

--select top 1 xrSpecialID from xrSpecial where Special='OAdj' order by xrSpecialID desc

SELECT * --delete
FROM [Assess50NC].[dbo].Image where PropertyID=2426 
SELECT * --delete
FROM [Assess50NC].[dbo].Sketch where PropertyID=2426 

/*
delete FROM [Assess50NC].[dbo].[Buildings] where PropertyID=2426
delete FROM [Assess50NC].[dbo].[BuildingDepreciation] where PropertyID=2426
delete FROM [Assess50NC].[dbo].BuildPermits where PropertyID=2426
delete FROM [Assess50NC].[dbo].GeneralNotes where PropertyID=2426
delete FROM [Assess50NC].[dbo].LivingUnits where PropertyID=2426
delete FROM [Assess50NC].[dbo].SketchedAreas where PropertyID=2426
delete FROM [Assess50NC].[dbo].SFYI where PropertyID=2426
delete FROM [Assess50NC].[dbo].Zoning where PropertyID=2426
delete FROM [Assess50NC].[dbo].Activities where PropertyID=2426
delete FROM [Assess50NC].[dbo].Properties where PropertyID=2426
delete FROM [Assess50NC].[dbo].Land where PropertyID=2426

delete FROM [Assess50NC].[dbo].Image where PropertyID=2426
delete FROM [Assess50NC].[dbo].Sketch where PropertyID=2426

*/