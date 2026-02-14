<cfparam  name="user_id" default="-1">
<!--- query for retrive the property information from property_registration table --->
<cfquery name="edit" datasource="project">
        SELECT property_id, p_name, p_type, rent, facility, vacant, p_only, city, p_state, image_path,address
        FROM project.property_registration 
        where owner_id= <cfqueryparam value="#user_id#" cfsqltype="CF_SQL_INTEGER">;
    </cfquery>
<!--- Display the query data in the data table --->
<cfoutput>
<body>
    <div class="container"> 
         <table id="example" class="table table-striped table-bordered" style="width:100%">
        <thead>
            <tr> 
                <th>Property_name</th>
                <th>Property_type</th>
                <th>Rent</th>
                <th>Facility</th>
                <th>Vacant</th>
                <th>Only-for</th>
                <th>City</th>
                <th>Image_Path</th>
                <th>Address</th>
                <th>Button</th>

            </tr>
        </thead>
        <tbody>
            <cfloop query="edit">
                <tr>
                    <td>#edit.p_name#</td>
                    <td>#edit.p_type#</td>
                    <td>#edit.rent#</td>
                    <td>#edit.facility#</td>
                    <td>#edit.vacant#</td>
                    <td>#edit.p_only#</td>
                    <td>#edit.city#</td>
                    <td>#edit.image_path#</td>
                    <td>#edit.address#</td>
                    <td><button type="button" class="btn btn-warning" data-toggle="modal" onclick="edit_value(#edit.property_id#)">Update</button></td>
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
