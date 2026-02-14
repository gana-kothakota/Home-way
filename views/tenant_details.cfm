
<cfparam  name="user_id" default="-1">
<cfquery name="details" datasource="project">
    SELECT request_id,user_name, full_name, phone, email, address from project.request where owner_id = <cfqueryparam value="#user_id#" cfsqltype="CF_SQL_INTEGER">
</cfquery>
<cfoutput>
<body>
    <div class="container"> 
        <table id="example" class="table table-striped table-bordered" style="width:100%">
        <thead>
            <tr>
                <th>User_name</th>
                <th>Full_name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Address</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <cfloop query="details">
                
                    <tr>
                    <td>#details.user_name#</td>
                    <td>#details.full_name#</td>
                    <td>#details.email#</td>
                    <td>#details.phone#</td>
                    <td>#details.address#</td>
                    <td><button type="button" class="btn btn-danger" onclick="delete_tanent(#details.request_id#)">Delete</button></td>
                </tr>
               
            
            </cfloop>
        </tbody>
        <tfoot>
            <!-- Add footer if necessary -->
        </tfoot>
        </table>
    </div>
</body>
</cfoutput>
