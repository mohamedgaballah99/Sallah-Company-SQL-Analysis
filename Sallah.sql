select * from Sallah_Data
--1. Retrieve all records related to the agent named "Rania".
select * from Sallah_Data where Agent_Name='Rania';

--2. Display the number of calls offered for each day.
select Date, Calls_Offered from Sallah_Data;

--3. List all unique agent names.
select Agent_Name from Sallah_Data group by Agent_Name;

--4. Calculate the average ASA (Average Speed of Answer).
select round(avg(ASA),1) as Average_Speed_of_Answer from Sallah_Data;

--5. Sort the data by the number of abandoned calls in descending order.
select * from Sallah_Data order by Calls_Abandon DESC;

---------------------------------------------------------------------------------------
--6. Calculate the total forecasted calls and total offered calls for the month of February.
select sum(Forecasted_Calls) as total_forecasted_calls ,sum(Calls_Offered) as total_offered_calls from Sallah_Data
where Date between '2022-2-1' and '2022-2-28';


--7. For each agent, calculate the call handling rate as a percentage of handled calls to offered calls.
select Agent_Name,Calls_Handled,Calls_Offered,
concat(round((cast(Calls_Handled as float)/ Calls_Offered)*100,2),'%') as percentage_handled_calls from Sallah_Data;


--8. Using a CASE statement, classify each day's ASA as: "Excellent" if ASA < 5 "Good" if ASA is between 5 
--and 10 - "Poor" if ASA > 10
select Date, round(ASA,2) as ASA,
	case
		when ASA < 5 then 'Excellent'
		when ASA between 5 and 10 then 'Good'
		else 'Poor' 
	end as Status
from Sallah_Data;


--9. Show the records where the number of abandoned calls is above the average number of abandoned calls.
--get avg=86
select avg(Calls_Abandon) from Sallah_Data
select Calls_Abandon from Sallah_Data where Calls_Abandon > (select avg(Calls_Abandon) from Sallah_Data);

--10. Create a SQL View that shows, for each agent, the total number of handled and abandoned calls.
create view [Agent_handled_abandoned] as
select Agent_Name,Calls_Handled,Calls_Abandon from Sallah_Data;

