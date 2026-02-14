<cfparam  name="user_id" default="-1">
 <!--- Query to fetch booking details for a specific tenant --->
<cfquery name="bookings" datasource="project">
            SELECT p.p_name, p.p_type,p.rent, p.facility, p.vacant,p.p_only,p.city,p.address,b.schedule,b.status
            FROM project.booking b
            LEFT JOIN project.property_registration p ON b.property_id = p.property_id
            LEFT JOIN project.registration r ON b.tenant_id = r.register_id
            WHERE b.tenant_id = <cfqueryparam value="#user_id#" cfsqltype="CF_SQL_INTEGER"> 
</cfquery>
<!--- add query data to data tables --->
<cfoutput>
<body>
    <div class="container"> 
        <table id="example" class="table table-striped table-bordered" style="width:100%">
        <thead>
            <tr>
                <th>Property_Name</th>
                <th>Property_Type</th>
                <th>Rent</th>
                <th>Facility</th>
                <th>Only for</th>
                <th>City</th>
                <th>Address</th>
                <th>Schedule-Date</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <cfloop query="bookings">
                <tr>
                    <td>#bookings.p_name#</td>
                    <td>#bookings.p_type#</td>
                    <td>#bookings.rent#</td>
                    <td>#bookings.facility#</td>
                    <td>#bookings.p_only#</td>
                    <td>#bookings.city#</td>
                    <td>#bookings.address#</td>
                    <td>#bookings.schedule#</td>
                    <td>#bookings.status#</td>
                </tr> 
            </cfloop>
        </tbody>
        <tfoot>
            <!-- Add footer if necessary -->
        </tfoot>
    </table>
        
</body>
</cfoutput>
