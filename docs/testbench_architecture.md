# Architecture
Test -> environment -> generator -> driver -> interface -> DUT. One monitor reconstructs output packets; one scoreboard compares them with driver expectations. Coverage samples driver events and monitor observations. Scoreboard permits unordered matching within destination; identical payloads cannot distinguish sources.
