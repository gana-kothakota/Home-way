<cfparam name="user_id" default="-1">
<cfquery name="reply" datasource="project">
    SELECT r.user_name, b.messages, p.property_id, p.p_name, b.comment_id
    FROM project.comment b
    LEFT JOIN project.property_registration p ON b.property_id = p.property_id
    LEFT JOIN project.registration r ON b.tenant_id = r.register_id
    WHERE p.owner_id = <cfqueryparam value="#user_id#" cfsqltype="CF_SQL_INTEGER">
</cfquery>
<cfoutput>
<body>
    <div class="container">
        <table id="example" class="table table-striped table-bordered" style="width:100%">
            <thead>
                <tr>
                    <th>User_Name</th>
                    <th>Comments</th>
                    <th>Property_Name</th>
                    <th>Reply</th>
                </tr>
            </thead>
            <tbody>
                <cfloop query="reply">
                    <tr>
                        <td>#reply.user_name#</td>
                        <td>#reply.messages#</td>
                        <td>#reply.p_name#</td>
                        <td>
                            <input type="text" id="replay_#reply.property_id#_#reply.comment_id#" placeholder="Enter your reply">
                            <button type="button" class="btn btn-warning" onclick="replay(#reply.property_id#, #reply.comment_id#)">Reply</button>
                        </td>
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
