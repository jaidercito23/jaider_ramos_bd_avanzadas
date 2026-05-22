<root>
{
   
    let $emps := doc("/db/HR_DATA/employees.xml")//row
    let $deps := doc("/db/HR_DATA/departments.xml")//row
    
   
    for $emp in $emps,
        $dep in $deps
    where string($emp/DEPARTMENT_ID) = string($dep/DEPARTMENT_ID)
    return 
        <row>
            <DEPARTMENT_ID>{data($emp/DEPARTMENT_ID)}</DEPARTMENT_ID>
            <DEPARTMENT_NAME>{data($dep/DEPARTMENT_NAME)}</DEPARTMENT_NAME>
            <MANAGER_ID>{data($dep/MANAGER_ID)}</MANAGER_ID>
            <LOCATION_ID>{data($dep/LOCATION_ID)}</LOCATION_ID>
        </row>
}
</root>
