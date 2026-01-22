

--Hourly total generation

SELECT 
    
    Date_Time_Hour_Beginning,
    Thermal_Generation + Nuclear_Generation +
    Hydro_Water_Generation + Eskom_OCGT_Generation +
    Eskom_Gas_Generation + Wind + PV + CSP + Other_RE
    AS Total_Generation_MW
FROM generation_data;

--Average generation per source

SELECT
    AVG(Thermal_Generation) AS Thermal,
    AVG(Nuclear_Generation) AS Nuclear,
    AVG(Wind) AS Wind,
    AVG(PV) AS Solar
FROM generation_data;


--Renewable penetration

SELECT
    AVG((Wind + PV + CSP + Other_RE) /
    (Thermal_Generation + Nuclear_Generation +
    Hydro_Water_Generation + Eskom_OCGT_Generation +
    Eskom_Gas_Generation + Wind + PV + CSP + Other_RE)) * 100
    AS Renewable_Percentage
FROM generation_data;
