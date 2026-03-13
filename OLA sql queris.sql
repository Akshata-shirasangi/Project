create database Ola;
use Ola;
select * from bookings;
create View Successful_Bookings As
select * from bookings
where Booking_Status='Success'; 
select * from Successful_Bookings; # retrieve all successful bookings

create view ride_distance_for_each_vehicle as
select Vehicle_Type ,avg(Ride_Distance)
as avg_distance from bookings
group by Vehicle_Type;
select * from ride_distance_for_each_vehicle; #Find avg ride distance for each vehicle type

create view canceled_rides_by_customer as
select count(*) from bookings
where Booking_Status ='Canceled by Customer';
select * from canceled_rides_by_customer;#Get the total number of canceled rides by customers

create view top_5_customers as
select customer_id,count(booking_id) as total_rides
from bookings
group by Customer_ID
order by total_rides desc limit 5;
select * from top_5_customers;# top 5 customers who booked highest rides

create view Canceled_by_drivers_P_C_Issues as
select count(*) from bookings
where Canceled_Rides_by_Driver ='Personal & Car related issues';
select * from Canceled_by_drivers_P_C_Issues;# driver who canceled the rides

create view Max_Min_Driver_Rating as
select Max(Driver_Ratings)as max_rating,
min(Driver_Ratings) as min_rating
from bookings where Vehicle_Type ='Prime Sedan';
select * from Max_Min_Driver_Rating ;#Max and Min driver ratings for prime sedan bookings

create view UPI_Payment as
select * from bookings 
where Payment_Method ='UPI';
select * from UPI_Payment;#all rides where payment was made using UPI

create view AVG_Cust_Rating as
select Vehicle_Type,avg(Customer_Rating) as avg_customer_rating
from bookings
group by Vehicle_Type;
select * from AVG_Cust_Rating;# Find avg customer rating per vehicle type

create view total_successful_ride_value as
select sum(booking_value) as total_successful_ride_value
from bookings
where Booking_Status='Success';
select * from total_successful_ride_value;#Successful riders from Booking status as success

create view Incomplete_Rides_Reason as
select Booking_id,Incomplete_Rides_Reason
from bookings
where Incomplete_Rides ='Yes';
select * from Incomplete_Rides_Reason;#List all  incomplete rides along with the reason


