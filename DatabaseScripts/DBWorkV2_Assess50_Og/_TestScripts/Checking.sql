/****** Script for SelectTopNRows command from SSMS  ******/
SELECT * -- delete
FROM [Assess50_Test].[ila].[ilaCAMAUpdates] where propertyID='19N02E-18-2-SW270-002-0015' 
SELECT * -- delete
FROM [Assess50_Test].[ila].[ilaCAMADataUpdates] where propertyID='19N02E-18-2-SW270-002-0015' order by TargetTable
SELECT * -- delete
FROM [Assess50_Test].[ila].[ilaCAMAMediaUpdates] where propertyID='19N02E-18-2-SW270-002-0015' 

--update [Assess50_Test].[ila].[ilaCAMAMediaUpdates] set DescString='[{"AverageWallHeight":0,"BaseArea":1580,"Code":"GLA","Description":"GLA1","Multiplier":1,"Name":"GLA","NetArea":1580,"PageIndex":0,"Perimeter":196,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":1,"WallArea":0},{"AverageWallHeight":0,"BaseArea":440,"Code":"GarAttach","Description":"Gar Att","Multiplier":1,"Name":"Attached","NetArea":440,"PageIndex":0,"Perimeter":84,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":230,"WallArea":0},{"AverageWallHeight":0,"BaseArea":36,"Code":"PorOpenSl","Description":"Porch OS","Multiplier":1,"Name":"Patio","NetArea":36,"PageIndex":0,"Perimeter":24,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":231,"WallArea":0},{"AverageWallHeight":0,"BaseArea":40,"Code":"PorOpenSl","Description":"Porch OS","Multiplier":1,"Name":"Patio","NetArea":40,"PageIndex":0,"Perimeter":26,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":232,"WallArea":0},{"AverageWallHeight":0,"BaseArea":60,"Code":"PorOpenSl","Description":"Porch OS","Multiplier":1,"Name":"Patio","NetArea":60,"PageIndex":0,"Perimeter":34,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":233,"WallArea":0},{"AverageWallHeight":0,"BaseArea":180,"Code":"91650","Description":"91650","Multiplier":1,"Name":"Added Carport Metal","NetArea":180,"PageIndex":0,"Perimeter":56,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","1980"]],"UniqueId":234,"WallArea":0},{"AverageWallHeight":0,"BaseArea":432,"Code":"92588","Description":"92009","Multiplier":1,"Name":"Outbuilding ","NetArea":432,"PageIndex":0,"Perimeter":96,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","1980"]],"UniqueId":235,"WallArea":0},{"AverageWallHeight":0,"BaseArea":800,"Code":"989","Description":"989","Multiplier":1,"Name":"NAV Barn","NetArea":800,"PageIndex":0,"Perimeter":120,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":236,"WallArea":0},{"AverageWallHeight":0,"BaseArea":240,"Code":"999","Description":"999","Multiplier":1,"Name":"NAV Outbuilding","NetArea":240,"PageIndex":0,"Perimeter":64,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":null,"UniqueId":237,"WallArea":0},{"AverageWallHeight":0,"BaseArea":400,"Code":"91650","Description":"91650","Multiplier":1,"Name":"Added Carport Metal","NetArea":400,"PageIndex":0,"Perimeter":80,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","2000"]],"UniqueId":238,"WallArea":0},{"AverageWallHeight":0,"BaseArea":600,"Code":"92588","Description":"Outbuilding Tool Shed Bldg ","Multiplier":1,"Name":"Outbuilding ","NetArea":600,"PageIndex":0,"Perimeter":100,"Sign":1,"SubtractedAreaIds":null,"SubtractedFromAreaId":0,"Tags":[["Year Built","2017"]],"UniqueId":317,"WallArea":0}]' where ID=29


select xrPrimaryLandUseID, * from Assess50_Test.dbo.Properties where UserAccount='R120131060' order by VersionID desc --VersionID=1527826
select * from xrLandUse where xrLandUseID in (23,24)
select BasementGarage, FullBath,xrExteriorWallID,FirePlaces, xrFoundationID, xrHeatID, PercentAirConditioned,xrRoofCoverID,xrRoofStructureID,xrQualityID,xrBuildingTypeID,xrStoryHeightID, * --delete
from Assess50_Test.dbo.Buildings where PropertyID=4293 and VersionID>1453130
order by versionid desc
select Rooms, * -- delete
from Assess50_Test.dbo.LivingUnits where PropertyID=2976 --and Rooms=5
order by versionid desc
select top 100 * from Assess50_Test.dbo.Activities where PropertyID=2976 order by VersionID desc


exec GetBuildingsForReference_List @xrCustomerID=1,@PropertyID=2976,@YearID=2022,@ActiveFlag=1
exec GetBuildings_List @PropertyID=2976,@YearID=2022,@ActiveFlag=1

--exec UpdateBuildings 
--@VersionID=1580078,@PropertyID=2015,@YearID=2022,@ActiveFlag=1,@BuildingID=2156,@SectionID=0,@UserBuildingReference=N'1',@UserSectionReference=N'0',@BuildingSequence=1,@xrValuationOptionID=0,@xrBuildingTypeID=2,@AverageHeightFloor=8,@xrExteriorWallID=16,@xrExteriorWallID2=0,@SecondaryExteriorWallPercent=0,@xrPartitionID=0,@xrFloorCoverID=1,@xrFloorCoverID2=0,@SecondaryFloorsPercent=0,@xrBasementFloorID=0,@BasementGarage=0,@xrParkingID=0,@xrElectricID=0,@xrInsulationID=0,@xrPlumbingID=0,@xrHeatFuelID=0,@xrHeatID=27,@xrHeatID2=0,@NumberofHeatingSystems=0.00,@PercentHeated=100.00,@SecondaryPercentHeated=0.00,@PercentAirConditioned=100.00,@xrIntVsExtID=0,@xrStoryHeightID=1,@xrFoundationID=4,@xrSubFloorID=0,@CommercialUnits=0,@xrCommercialUOMID=0,@ResidentialUnits=1,@xrFrameID=0,@xrInteriorWallID=1,@xrInteriorWallID2=0,@SecondaryInteriorWallPercent=0,@xrRoofStructureID=4,@xrRoofCoverID=4,@Color=NULL,@xrViewCodeID=0,@xrQualityID=4,@YearBuilt=1991,@EffectiveYearBuilt=1991,@xrCondoLocationID=1,@xrCondoFloorLevelID=0,@CondoFloorsInBuilding=0,@CondoPercentOwner=0.00000,@xrComplexID=0,@xrAltLandUseID=23,@AltLandUsePercent=100,@xrJurisdictionID=1908,@FullBath=1,@xrFullBathRatingID=0,@AdditionalFullBath=0,@xrAdditionalFullBathRatingID=0,@ThreeQuarterBath=0,@xrThreeQuarterBathRatingID=0,@AdditionalThreeQuarterBath=0,@xrAdditionalThreeQuarterBathRatingID=0,@HalfBath=1,@xrHalfBathRatingID=0,@AdditionalHalfBath=0,@xrAdditionalHalfBathRatingID=0,@OtherFixtures=7,@xrOtherFixturesRatingID=1,@Kitchen=0,@xrKitchenRatingID=0,@AdditionalKitchen=0,@xrAdditionalKitchenRatingID=0,@FirePlaces=1,@xrFirePlaceRatingID=0,@WSFlues=0,@xrWSFluesRatingID=0,@SolarHotWaterPercent=0.00,@CentralVacuumPercent=0.00,@PercentCommonWall=0,@PercentSprinkled=0,@xrShapeID=0,@MobileHomeLength=0.00,@MobileHomeWidth=0.00,@Perimeter=0.00,@NetFactor=NULL,@xrDeveloperID=48,@BuildingName=NULL,@OverrideValue=NULL,@ElevatorsPercent=NULL,@SecondaryRoofStructurePercent=NULL,@SecondaryRoofCoverPercent=NULL,@xrRoofStructureID2=0,@xrRoofCoverID2=0,@xrCeilingCoverID=0,@xrCeilingCoverID2=0,@SecondaryCeilingCoverPercent=NULL,@xrFrameID2=0,@SecondaryFramePercent=NULL,@Quantity=NULL,@xrKitchenStyleID=NULL,@xrKitchenTypeID=NULL,@xrKitchenStyle2ID=NULL,@xrKitchenStyle3ID=NULL,@NumberParkingSpots=NULL,@xrHotWaterTypeID=NULL,@xrBathRoomStyle1ID=0,@xrBathRoomStyle2ID=0,@xrBathroomStyle3ID=0,@PentHouseUnitFlag=NULL,@IsInlawSuite=NULL,@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-04-26 12:43:22'

--exec AddBuildings @VersionID=0,@PropertyID=2015,@YearID=2022,@ActiveFlag=1,@BuildingID=367033,@SectionID=0,@UserBuildingReference=N'Test adding a new 
--building',@UserSectionReference=N'0',@BuildingSequence=2,@xrValuationOptionID=NULL,@xrBuildingTypeID=9,@AverageHeightFloor=NULL,@xrExteriorWallID=0,@xrExteriorWallID2=0,@SecondaryExteriorWallPercent=NULL,@xrPartitionID=0,@xrFloorCoverID=0,@xrFloorCoverID2=0,@SecondaryFloorsPercent=NULL,@xrBasementFloorID=0,@BasementGarage=NULL,@xrParkingID=0,@xrElectricID=0,@xrInsulationID=0,@xrPlumbingID=0,@xrHeatFuelID=0,@xrHeatID=0,@xrHeatID2=0,@NumberofHeatingSystems=NULL,@PercentHeated=NULL,@SecondaryPercentHeated=NULL,@PercentAirConditioned=NULL,@xrIntVsExtID=0,@xrStoryHeightID=14,@xrFoundationID=0,@xrSubFloorID=0,@CommercialUnits=NULL,@xrCommercialUOMID=0,@ResidentialUnits=NULL,@xrFrameID=0,@xrInteriorWallID=0,@xrInteriorWallID2=0,@SecondaryInteriorWallPercent=NULL,@xrRoofStructureID=0,@xrRoofCoverID=0,@Color=NULL,@xrViewCodeID=0,@xrQualityID=4,@YearBuilt=2022,@EffectiveYearBuilt=NULL,@xrCondoLocationID=0,@xrCondoFloorLevelID=0,@CondoFloorsInBuilding=NULL,@CondoPercentOwner=NULL,@xrComplexID=0,@xrAltLandUseID=0,@AltLandUsePercent=NULL,@xrJurisdictionID=0,@FullBath=NULL,@xrFullBathRatingID=0,@AdditionalFullBath=NULL,@xrAdditionalFullBathRatingID=0,@ThreeQuarterBath=NULL,@xrThreeQuarterBathRatingID=0,@AdditionalThreeQuarterBath=NULL,@xrAdditionalThreeQuarterBathRatingID=0,@HalfBath=NULL,@xrHalfBathRatingID=0,@AdditionalHalfBath=NULL,@xrAdditionalHalfBathRatingID=0,@OtherFixtures=NULL,@xrOtherFixturesRatingID=0,@Kitchen=NULL,@xrKitchenRatingID=0,@AdditionalKitchen=NULL,@xrAdditionalKitchenRatingID=0,@FirePlaces=NULL,@xrFirePlaceRatingID=0,@WSFlues=NULL,@xrWSFluesRatingID=0,@SolarHotWaterPercent=NULL,@CentralVacuumPercent=NULL,@PercentCommonWall=NULL,@PercentSprinkled=NULL,@xrShapeID=0,@MobileHomeLength=NULL,@MobileHomeWidth=NULL,@Perimeter=NULL,@NetFactor=NULL,@xrDeveloperID=0,@BuildingName=NULL,@OverrideValue=NULL,@ElevatorsPercent=NULL,@SecondaryRoofStructurePercent=NULL,@SecondaryRoofCoverPercent=NULL,@xrRoofStructureID2=NULL,@xrRoofCoverID2=NULL,@xrCeilingCoverID=NULL,@xrCeilingCoverID2=NULL,@SecondaryCeilingCoverPercent=NULL,@xrFrameID2=NULL,@SecondaryFramePercent=NULL,@Quantity=NULL,@xrKitchenStyleID=NULL,@xrKitchenTypeID=NULL,@xrKitchenStyle2ID=NULL,@xrKitchenStyle3ID=NULL,@NumberParkingSpots=NULL,@xrHotWaterTypeID=NULL,@xrBathRoomStyle1ID=NULL,@xrBathRoomStyle2ID=NULL,@xrBathroomStyle3ID=NULL,@PentHouseUnitFlag=NULL,@IsInlawSuite=NULL,@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-04-28 15:12:55'

SELECT * FROM [Assess50_Test].[ila].[ilaCAMADataUpdates] where propertyID='19N02E-18-2-SW270-002-001' and RowPKFilter='VersionID=1527826' order by TargetTable
select xrBuildingTypeID, Fireplaces, xrFoundationID, PercentAirConditioned, * -- delete
from Assess50_Test.dbo.Buildings where PropertyID=1210 and VersionID>1527826


SELECT * FROM [Assess50_Test].[ila].[ilaCAMADataUpdates] where propertyID='19N02E-18-2-SW270-002-001' and RowPKFilter='VersionID=802' order by TargetTable
select Rooms, * -- delete
from Assess50_Test.dbo.LivingUnits where PropertyID=1210 and VersionID>802


SELECT * FROM [Assess50_Test].[dbo].[Image] as i inner join [Assess50_Test].[dbo].[ImageData] as id on id.ImageDataID=i.ImageDataID where PropertyID=1210
select * from [Assess50_Test].[dbo].[Sketch] where PropertyID=1210 order by VersionID
select * from Assess50_Test.dbo.Buildings where PropertyID=1210

select * -- delete
from [Assess50_Test].[dbo].[Sketch] where PropertyID=1210 and VersionID>1172318

SELECT * -- delete
FROM [Assess50_Test].[dbo].[Image]  where PropertyID=1210 and ImageDataID>1890935
SELECT * -- delete
FROM [Assess50_Test].[dbo].[ImageData] where ImageDataID>1890935

--declare @newMediaData varbinary(max)=null
--select @newMediaData=SketchData from [dbo].[Sketch] as id where VersionID=1171934
--update [dbo].[Sketch] set SketchData=@newMediaData where VersionID=1172318

select * -- delete
from Assess50_Test.dbo.SketchedAreas where PropertyID=1210 and VersionID>2385120
	--and BuildingID=367264

select xrGasInspectionID, * from Assess50_Test.dbo.BuildPermits where PropertyID=4293

-- Re-calc
--exec CalcHandlerMain @xrCustomerID=1,@YearID=2023,@PARAccount=1210,@PARTo=1210,@FilterString=N'',@SubsetOptions=N'',@ParUserID=N'OKLAHOMA_COUNTY\arlookabout',@ParReason=N'-1',@ActiveFlag=1,@xrSaveCategoryID=0,@ListOfValuationOptions=N' Select 1 '
--exec GetCalcHistoryNegativeChange_List @PropertyID=1210,@YearID=2023,@ActiveFlag=1,@xrChangeReasonID=-1
--exec GetCoreRESystem_List @xrCustomerID=1,@YearID=2023,@ActiveFlag=1
--exec GetxrChangeReason_List @xrCustomerID=1,@YearID=2023,@ActiveFlag=1
--exec UpdateCalcHistory @VersionID=29923931,@PropertyID=1210,@YearID=2023,@ActiveFlag=1,@CalcHistoryID=28303383,@xrLandUseOldID=25,@xrLandUseNewID=25,@OldValue=198000.00000,@NewValue=198000.00000,@DifferenceValue=0.00000,@xrChangeReasonID=0,@BatchReason=N'SketchedAreas',@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-06-10 11:32:00'

select top 10 * from Assess50_Test.dbo.CalcHistory where PropertyID=1945 order by VersionID desc

--29924109