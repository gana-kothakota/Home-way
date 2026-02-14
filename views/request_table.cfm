<cfparam name="user_id" default="-1">
  <!-- Query to fetch booking details for properties owned by a specific owner -->
<cfquery name="details" datasource="project">
    SELECT 
        r.user_name, r.full_name, r.email, r.phone, r.alt_phone, r.address, 
        b.booking_id, b.status, b.schedule
    FROM project.booking b
    LEFT JOIN project.property_registration p ON b.property_id = p.property_id
    LEFT JOIN project.registration r ON b.tenant_id = r.register_id
    WHERE p.owner_id = <cfqueryparam value="#user_id#" cfsqltype="CF_SQL_INTEGER">
</cfquery>
<!--- Add query data to the data table --->
<cfoutput>
<body>
    <div class="container">
        <table id="example" class="table table-striped table-bordered" style="width:100%">
            <thead>
                <tr>
                    <th>User_Name</th>
                    <th>Full_Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Alternate_Number</th>
                    <th>Address</th>
                    <th>Schedule-Date</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <cfloop query="details">
                    <cfif details.status eq "Pending">
                        <tr>
                            <td>#details.user_name#</td>
                            <td>#details.full_name#</td>
                            <td>#details.email#</td>
                            <td>#details.phone#</td>
                            <td>#details.alt_phone#</td>
                            <td>#details.address#</td>
                            <td>#details.schedule#</td>
                            <td>
                                <div class="btn-group" role="group" aria-label="Action buttons">
                                    <button type="button" class="btn btn-success" onclick="Accept_value(#details.booking_id#)">Accept</button>
                                    <button type="button" class="btn btn-danger" onclick="delete_value(#details.booking_id#)">Delete</button>
                                </div>
                            </td>
                        </tr>
                    </cfif>
                </cfloop>
            </tbody>
            <tfoot>
                <!-- Add footer if necessary -->
            </tfoot>
        </table>
    </div>
</body>
</cfoutput>
