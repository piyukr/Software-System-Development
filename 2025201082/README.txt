CS6.302 Lab 2 - SQL Stored Procedures and Cursors


Student: Piyush Kumar Agarwal
Roll number: 2025201082
Git Repository: https://github.com/piyukr/Software-System-Development/


FILES INCLUDED:
q1.sql - contains ListAllSubscribers() procedure using cursor
q2.sql - contains GetWatchHistoryBySubscriber() procedure
q3.sql - contains AddSubscriberIfNotExists() procedure
q4.sql - contains SendWatchTimeReport() procedure
q5.sql - contains PrintAllSubscribersWatchHistory() procedure

SETUP STEPS:

(1) Create Database:
    -- CREATE DATABASE netflix;
    -- USE netflix;

(2) Load Sample Data:
	
	From the given assignment document, execute the:
    -- Tables' creation code 
    -- Data insertion code


(3) Execute Solutions:

    -- Open MySQL Workbench and connect to server
    -- Run each .sql file in order (q1.sql -> q2.sql -> q3.sql -> q4.sql -> q5.sql)



(4) Test Commands:

-- Q1: List all subscribers using cursor
CALL ListAllSubscribers();

-- Q2: Get watch history for specific subscriber
CALL GetWatchHistoryBySubscriber(1);
CALL GetWatchHistoryBySubscriber(2);

-- Q3: Add new subscriber if doesn't exist
CALL AddSubscriberIfNotExists('John Doe');

-- Q4: Watch time report for subscribers with history
CALL SendWatchTimeReport();

-- Q5: All subscribers' complete watch history
CALL PrintAllSubscribersWatchHistory();
