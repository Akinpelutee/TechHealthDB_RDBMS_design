--TechHealth Analytics wants to identify which devices are recording more steps than the average across all devices. 

SELECT d.device_id,
       d.user_id,
       d.device_type,
       d.total_steps_recorded
FROM devices d
WHERE d.total_steps_recorded > 
( 
	SELECT AVG(total_steps_recorded)
	FROM devices
)
ORDER BY d.total_steps_recorded DESC;