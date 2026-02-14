<cfcomponent>
    <cffunction name="accept_request" access="public" >
        <cfargument name="user_id" type="any" required="true">
        <cfset value ="true">
        <cfquery name="tentantRequestStatus" datasource="project">
    UPDATE project.booking
    SET status = <cfqueryparam value="Accepted" cfsqltype="cf_sql_varchar">
    WHERE booking_id = <cfqueryparam value="#arguments.user_id#" cfsqltype="cf_sql_integer">
        </cfquery>

        <cfquery name="getOwnerID" datasource="project">
            SELECT owner_id
            FROM project.property_registration
            WHERE property_id = (
                SELECT property_id
                FROM project.booking
                WHERE booking_id = <cfqueryparam value="#arguments.user_id#" cfsqltype="cf_sql_integer">
            )
        </cfquery>

<!--- <cfset ownerId =  getdetails.owner_id> --->
        <cfquery name="details" datasource="project">
            SELECT r.user_name, r.full_name,r.email, r.phone, r.alt_phone, r.address,b.booking_id,b.status,p.owner_id,b.tenant_id
            FROM project.booking b
            LEFT JOIN project.property_registration p ON b.property_id = p.property_id
            LEFT JOIN project.registration r ON b.tenant_id = r.register_id
            WHERE p.owner_id = <cfqueryparam value="#getOwnerID.owner_id#" cfsqltype="CF_SQL_INTEGER"> 
        </cfquery>

        <cfquery datasource="project" name="insert">
                INSERT INTO project.request(
                    user_name,
                    full_name,
                    email,
                    phone,
                    address,
                    owner_id
                )
                VALUES (
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(details.user_name)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(details.full_name)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(details.email)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(details.phone)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(details.address)#">,
                    <cfqueryparam cfsqltype="cf_sql_integer" value="#trim(details.owner_id)#">
                )
        </cfquery>
    <cfreturn value>
    </cffunction>
</cfcomponent>
