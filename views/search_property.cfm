<cfparam name="type" default="">
<cfparam name="rent" default="">
<cfparam name="location" default="">
<!-- Query to fetch properties based on type, rent, and location -->
<cfquery name="check" datasource="project">
    SELECT property_id, p_name, p_type, rent, facility, vacant, p_only, city, p_state, image_path, address
    FROM project.property_registration  
    WHERE p_type ILIKE <cfqueryparam value="%#type#%" cfsqltype="cf_sql_varchar"> 
      AND rent ILIKE <cfqueryparam value="%#rent#%" cfsqltype="cf_sql_varchar"> 
      AND city ILIKE <cfqueryparam value="%#location#%" cfsqltype="cf_sql_varchar">
</cfquery>
<!--- Add the query data to card --->
<cfoutput>
    <cfif check.recordCount EQ 0>
        <div class="search-results">
            <p style="justify-content:center;">No properties found.</p>
        </div>
    <cfelse>
        <div class="card-container row">
            <cfloop query="check">
                <div class="card">
                    <h2>#check.p_name#</h2>
                    <img src="./media/#check.image_path#" alt="#check.p_name#" class="fixed-size">
                    <p>Type: #check.p_type#</p>
                    <p>Rent: #check.rent#</p>
                    <p>Vacant: #check.vacant#</p>
                    <p>City: #check.city#</p>
                    <cfif not structKeyExists(session, "role_name")>
                        <input type="button" value="Get Owner Details" onclick="location.href = './views/login_form.cfm';">
                    <cfelse>
                        <cfif check.vacant EQ 'vacant'>
                            <button onclick="showMore(#check.property_id#)">Show More</button>
                        <cfelse>
                            <button disabled>Occupied</button>
                        </cfif>
                    </cfif>
                </div>
            </cfloop>
        </div>
    </cfif>
</cfoutput>
