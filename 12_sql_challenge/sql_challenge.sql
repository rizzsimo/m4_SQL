/* The Challenge: Is the "actual_elapsed_time" column accurate?
 *
 * As a Data Analyst, it is essential to ensure the reliability of your data.
 * The "actual_elapsed_time" column in the flights table shows the current data on the time from departure 
 * to arrival. Since it's unlikely there is a timer running for each flight, the value is probably 
 * calculated afterward. We might want to double-check this to ensure our analysis and recommendations are 
 * accurate. Verifying it will give us a solid basis for making decisions.
 */

SELECT 'cnt_all_rows' AS metric, COUNT(*) AS value  FROM flights
UNION ALl
SELECT 'count_actual_elapsed_time', COUNT(actual_elapsed_time) FROM flights
UNION ALl
SELECT 'count_dep_time', COUNT(dep_time) FROM flights
UNION ALl
SELECT 'count_arr_time', COUNT(arr_time) FROM flights
UNION ALl
SELECT 'count_arr_time_no_elapsed_time', COUNT(arr_time) FROM flights WHERE actual_elapsed_time IS NULL
UNION ALl
SELECT 'count_arr_time_diverted', COUNT(arr_time) FROM flights WHERE diverted = 1
UNION ALl
SELECT 'count_arr_time_diverted_no_elapsed_time', COUNT(arr_time) FROM flights WHERE diverted = 1 AND actual_elapsed_time IS NULL
UNION ALl
SELECT 'count_arr_time_without_diverted', COUNT(arr_time) - (SELECT COUNT(arr_time) FROM flights WHERE diverted = 1) FROM flights

/* 1.Using the data in the remaining columns in the flights table, can you think of a way to verify our assumption?
 *   Please provide a text answer below.
 */

-- add your written text answer here

/* 2.1 The first step is to become familiar with the dep_time, arr_time and actual_elapsed_time columns.
 *   Based on the column names and what you already know from previous exercises about the information 
 * that is stored in these three columns, what are your assumptions about the data types of the values?
 * Check the source documentation.
 */

-- According to the documentation:
-- arr_time is ... 
-- dep_time is ...
-- actual_elapsed_time ...  

/* 2.2 Retrieve all unique values from these columns in three separate queries and switch between ascending/descending order.
 *     Did your assumptions turn out to be correct?
 * 	   Please provide the queries and observations as text below.
 */


-- arr_time column is ...


-- dep_time is column is...


-- actual_elapsed_time column is ...

/* 3.1 Next, calculate the difference of dep_time and arr_time and call it flight_duration.
 * 	   Please provide the query below.
 */




/* 3.2 Are the calculated flight duration values correct? Compare it with the actual_elapsed_time column.
 *  If not, what's the problem and how can we solve it?
 *     Please provide the query and a text answer below.
 */





/* 4 In order to calculate correct flight duration values we need to convert dep_time, arr_time and actual_elapsed_time 
 *   into useful data types first.
 *   Change dep_time and arr_time into TIME variables, call them dep_time_f and arr_time_f. 
 *   Change actual_elapsed_time into an INTERVAL variable, call it actual_elapsed_time_f.
 *   Query flight_date, origin, dest, dep_time, dep_time_f, arr_time, arr_time_f, actual_elapsed_time and actual_elapsed_time_f.
 *   Please provide the query below.
 */




/* 5.1 Querying the raw columns next to the ones we have transformed, makes it a lot easier to compare the result to the input.
 *     This allows for quick prototyping and debugging and helps to understand how functions work. 
 *     To optimize our query in terms of performance and readability, we can always remove unneccessary columns in the end. 
 *     Use the previous query and calculate the difference of arr_time_f and dep_time_f and call it flight_duration_f.
 * 	   Please provide the query below.
 */
 



/* 5.2 Compare the calculated flight duration values in flight_duration_f with the values in the actual_elapsed_time_f column:
 * show 
 * 		- total number of "same value" match
 * 		- total count of all values 
 * 		- calculate the percentage of values that are equal in both columns vs total count of all values
 * Please provide the query below.
 */




/* 5.3 Given the percentage of matching values, can you come up with possible explanations for why the rate is so low?
 *     Please provide a text answer below.
 */




/* 6.1 Differences due to time zones might be one reason for the low rate of matching values.
 *     To make sure the dep_time and arr_time values are all in the same time zone we need to know in which time zone they are.
 *     Take your query from exercise 5.1 and add the time zone values from the airports table.
 * 	   Make sure to transform them to INTERVAL and change their names to origin_tz and dest_tz.
 *     Please provide the query below.
 */





/* 6.2 Use the time zone columns to convert dep_time_f and arr_time_f to UTC and call them dep_time_f_utc and arr_time_f_utc.
 * 	   Calculate the difference of both columns and call it flight_duration_f_utc.
 *     Please provide the query below.
 */





/* 6.3 Again, calculate the percentage of matching records using the new flight_duration_f_utc column.
 *     Try to round the result to two decimals.
 *     Explain the increase in matching records.
 *     Please provide the query and a text answer below.
 */




/* Extra Challenge
 * For the essential part of the SQL challenge, it's ok if you just read through the SQL query.
 * Queries 7.1 and 7.2 are just there to make you aware of the problem...
 * Query 7.3 actual implements a solution. Pay especially attention to the CASE WHEN statement.
 * this is the statement that fixes the issue for overnight flights
 */

/* 7.1 We managed to increase the rate of matching records to >80%, but it's still not at 100%.
 *     Could overnight flights be an issue?
 *     What is special about values in the flight_duration_f_utc column for overnight flights?
 * 	   Hint: order by flight_duration_f_utc
 *     Please provide the query and a text answer below.
 */

-- Answer: ...




/* 7.2 Calculate the total number of flights that arrived after midnight UTC.
 *     Please provide the query below.
 */




/* 7.3 Use your knowledge from 7.1 and 7.2 to increase the rate of matching records even further.
 *     Please provide the query below.
 */




/*
 * ok great! we get a match of >90%! We leave it at that for now...
 * After this long part of verifying the column actual_elapsed_time we feel confident
 * to make analysis based on this column and give out business recommendations.
*/

/* The flight-scheduling department needs support with their monthly review of scheduled 
 * flight durations. Their job is it to define the most accurate flight durations for all
 * available routes. It works the following: you have 'scheduled departing time'
 * and the flight-scheduling department is in charge of defining the 'scheduled arrival time'. 
 * Given these two times, you can calculate the 'scheduled flight duration'.
 * The 'scheduled flight duration' is the metric the department wants to review. 
 * How accurate is the metric 'scheduled flight duration' compared to the 'actual_elapsed_time'? 
 * The team is especially interested if 'scheduled flight duration' is shorter than 'actual_elapsed_time'.
 * They want to know which routes have the highest share of flights where 
 * the 'scheduled flight duration' is shorter than 'actual_elapsed_time'? 
 * and what's the average difference for flights on that route? 
 * To make it worthwhile, they focus on routes that had at least 30 flights in January.
 * You as an analyst are asked to answer these questions with the help of the available data.
 * You are asked to summarize your main findings in a short text.
*/


-- DST
https://openflights.org/help/time.php