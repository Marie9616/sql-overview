/*
Example lesson stub
*/
SELECT	PatientId,
		ps.Hospital,
		ps.Ward,
		ps.AdmittedDate,
		ps.DischargeDate,
		DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay
FROM	PatientStay AS ps
where ps.Hospital IN ('Kingston', 'PRUH')
AND ps. AdmittedDate between '2024-02-27' and '2024-03-01'
--AND ps.Ward in ('Day Surgery','General Surgery')
--and ps.Ward LIKE'%s%'
ORDER BY ps.AdmittedDate asc, ps.PatientId DESC;

