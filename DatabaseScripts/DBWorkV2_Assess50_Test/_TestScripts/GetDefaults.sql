use Assess50

-- Defaults for inserts
select * from CoreUserTextFields
where ScreenTag like'Building%'

-- Fields
select * from CoreFields
where CoreFieldID in (193,144,161)

-- Function for the defaults
select * from GetCoreUserTextFieldsTable(1,2022,1)
where ScreenTag like'Building%'


