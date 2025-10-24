
-- Update the SubArea string

--exec ConvertSketch_InitNet 
--@xrCustomerID=1,
--@yearid=N'2022',
--@PropertyID=N'1210',
--@BuildingID=N'1273',
--@String=N'#Update\n1210 2022 1273\n-----------------------\nGLA 1584 196 N=0  ID=1 ,0\nGarAttach 440 84 N=0  ID=230 ,1\nPorOpenSl 36 24 N=0  ID=231 ,2\nPorOpenSl 40 26 N=0  ID=232 ,3\nPorOpenSl 60 34 N=0  ID=233 ,4\n91650 180 56 N=0  ID=234 Yr=1980 ,5\n92588 432 96 N=0  ID=235 Yr=1980 ,6\n989 800 120 N=0  ID=236 ,7\n999 240 64 N=0  ID=237 ,8\n91650 400 80 N=0  ID=238 Yr=2000 ,9\n92588 600 100 N=0  ID=317 Yr=2017 ,10\n',
--@UserID=N'OKLAHOMA_COUNTY\arlookabout',
--@ComputerID=N''


declare @descString varchar(max)='[{"AverageWallHeight":0,"BaseArea":1584,"Code":"GLA","Description":"GLA1","Multiplier":1,"Name":"GLA","NetArea":1584,"PageIndex":0,"Perimeter":196,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":1,"WallArea":0},{"AverageWallHeight":0,"BaseArea":440,"Code":"GarAttach","Description":"Gar Att","Multiplier":1,"Name":"Attached","NetArea":440,"PageIndex":0,"Perimeter":84,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":230,"WallArea":0},{"AverageWallHeight":0,"BaseArea":36,"Code":"PorOpenSl","Description":"Porch OS","Multiplier":1,"Name":"Patio","NetArea":36,"PageIndex":0,"Perimeter":24,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":231,"WallArea":0},{"AverageWallHeight":0,"BaseArea":40,"Code":"PorOpenSl","Description":"Porch OS","Multiplier":1,"Name":"Patio","NetArea":40,"PageIndex":0,"Perimeter":26,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":232,"WallArea":0},{"AverageWallHeight":0,"BaseArea":60,"Code":"PorOpenSl","Description":"Porch OS","Multiplier":1,"Name":"Patio","NetArea":60,"PageIndex":0,"Perimeter":34,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":233,"WallArea":0},{"AverageWallHeight":0,"BaseArea":180,"Code":"91650","Description":"91650","Multiplier":1,"Name":"Added Carport Metal","NetArea":180,"PageIndex":0,"Perimeter":56,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","1980"]],"UniqueId":234,"WallArea":0},{"AverageWallHeight":0,"BaseArea":432,"Code":"92588","Description":"92009","Multiplier":1,"Name":"Outbuilding ","NetArea":432,"PageIndex":0,"Perimeter":96,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","1980"]],"UniqueId":235,"WallArea":0},{"AverageWallHeight":0,"BaseArea":800,"Code":"989","Description":"989","Multiplier":1,"Name":"NAV Barn","NetArea":800,"PageIndex":0,"Perimeter":120,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":236,"WallArea":0},{"AverageWallHeight":0,"BaseArea":240,"Code":"999","Description":"999","Multiplier":1,"Name":"NAV Outbuilding","NetArea":240,"PageIndex":0,"Perimeter":64,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":237,"WallArea":0},{"AverageWallHeight":0,"BaseArea":400,"Code":"91650","Description":"91650","Multiplier":1,"Name":"Added Carport Metal","NetArea":400,"PageIndex":0,"Perimeter":80,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","2000"]],"UniqueId":238,"WallArea":0},{"AverageWallHeight":0,"BaseArea":600,"Code":"92588","Description":"Outbuilding Tool Shed Bldg ","Multiplier":1,"Name":"Outbuilding ","NetArea":600,"PageIndex":0,"Perimeter":100,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","2017"]],"UniqueId":317,"WallArea":0}]'

---- Re-format the string below:
--#Update\n
--1210 2022 1273\n
-------------------------\n
--GLA 1584 196 N=0  ID=1 ,0\n
--GarAttach 440 84 N=0  ID=230 ,1\n
--PorOpenSl 36 24 N=0  ID=231 ,2\n
--PorOpenSl 40 26 N=0  ID=232 ,3\n
--PorOpenSl 60 34 N=0  ID=233 ,4\n
--91650 180 56 N=0  ID=234 Yr=1980 ,5\n
--92588 432 96 N=0  ID=235 Yr=1980 ,6\n
--989 800 120 N=0  ID=236 ,7\n
--999 240 64 N=0  ID=237 ,8\n
--91650 400 80 N=0  ID=238 Yr=2000 ,9\n
--92588 600 100 N=0  ID=317 Yr=2017 ,10\n



		--select Code,NetArea,Perimeter,UniqueId,ROW_NUMBER() over(order by UniqueId) - 1,
		--	YearBuilt
	select stuff((select AreaString as [text()]
	from
	(
		select Code+' '+cast(NetArea as varchar(100))+' '+cast(Perimeter as varchar(100))+' N=0  ID='+cast(UniqueId as varchar(50)) 
			+case when YearBuilt<>'' then ' Yr='+YearBuilt else '' end
			+' ,'+cast(ROW_NUMBER() over(order by UniqueId)-1 as varchar(10))+'\n' as AreaString
        FROM OPENJSON(@descString, '$')
        WITH(
			Code varchar(max) '$.Code',
            NetArea FLOAT '$.NetArea',
            Perimeter FLOAT '$.Perimeter',
            UniqueId INT '$.UniqueId',
			Tags nvarchar(max) '$.Tags' as json
        ) as Roots
		cross apply openjson (isnull(Roots.Tags,'[["Year Built",""]]'))
		with
		(
			YearBuiltArray nvarchar(max) '$' as json
		) as YBuiltArray
		cross apply openjson (replace(replace(replace(YBuiltArray.YearBuiltArray,'[','{'),',',':'),']','}'))
		with
		(
			YearBuilt nvarchar(max) '$."Year Built"'
		) as YBuilt
	) as AreaStringList FOR XML PATH('')),1,0,'') AS Result




		select Code,NetArea,Perimeter,UniqueId,Tags,ROW_NUMBER() over(order by UniqueId) - 1
        FROM OPENJSON(@descString, '$')
        WITH(
			Code varchar(max) '$.Code',
            NetArea FLOAT '$.NetArea',
            Perimeter FLOAT '$.Perimeter',
            UniqueId INT '$.UniqueId',
			Tags nvarchar(max) '$.Tags' as json
        ) as Roots


--declare @test varchar(max)='{"Year Built":"1980"}'
--select *
--from OPENJSON(@test,'$')
--with(
--	YearBuilt varchar(100) '$."Year Built"'
--	)

--exec UpdateSketch 
--@VersionID=1172318,
--@PropertyID=1210,
--@BuildingID=1273,
--@YearID=2023,
--@ActiveFlag=1,
--@SketchID=1273,
--@SketchData=,
--@SketchImage=,
--@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',
--@CreateDate='2022-06-07 12:55:45'

		--declare @sql nvarchar(max)=null
		--select @sql = 'update [dbo].'+@targetTable+' set CreateUser='''+@modifiedBy+''', CreateDate='''+cast(GETDATE() as varchar(100))
		--	+''', SketchData=@newMediaData, SketchImage=@newMediaData2 where PropertyID='+cast(@propertyID as varchar(20))+' and VersionID='+cast(@versionID as varchar(20))
		----select @sql

		---- Update the sketch data
		--EXECUTE sp_executesql @sql, N'@newMediaData varbinary(max), @newMediaData2 varbinary(max)', @newMediaData=@newMediaData, @newMediaData2=@newMediaData2

		select GETDATE()
