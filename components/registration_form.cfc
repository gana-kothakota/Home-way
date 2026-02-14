<cfcomponent>
    <cffunction name="valuesOfForm" access="public">
        <cfargument name="username" type="string" />
        <cfargument name="fullname" type="string" />
        <cfargument name="email" type="string" />
        <cfargument name="phone" type="string" />
        <cfargument name="alt_phone" type="string" />
        <cfargument name="password" type="string" />
        <cfargument name="address" type="string" />
        <cfargument name="role" />

        <cfquery name="qGetRecord" datasource="project">
            <!--- Your SELECT Query for finding the data --->
            SELECT user_name, phone, email
            FROM project.registration
            WHERE user_name = <cfqueryparam value="#arguments.username#" cfsqltype="cf_sql_varchar">
            OR phone = <cfqueryparam value="#arguments.phone#" cfsqltype="cf_sql_varchar">
            OR email = <cfqueryparam value="#arguments.email#" cfsqltype="cf_sql_varchar">
        </cfquery>

        <cfset var=false />

        <cfif qGetRecord.recordCount EQ 0>
            <cfquery datasource="project" name="insert">
                INSERT INTO project.registration (
                    user_name,
                    full_name,
                    email,
                    phone,
                    alt_phone,
                    address,
                    password
                )
                VALUES (
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(arguments.username)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(arguments.fullname)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(arguments.email)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(arguments.phone)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(arguments.alt_phone)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(arguments.address)#">,
                    <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(arguments.password)#">
                )
                RETURNING register_id;
            </cfquery>
        <cfelse>
            <cfoutput>'alredy there'</cfoutput>
        </cfif>

        <cfset var user_id = "#insert.register_id#" />

        <cfquery datasource="project" name="mapping">
            INSERT INTO project.role_mapping (register_id, role_id)
            VALUES (
                <cfqueryparam cfsqltype="cf_sql_integer" value="#user_id#">,
                <cfqueryparam cfsqltype="cf_sql_integer" value="#arguments.role#">
            );
        </cfquery>

        <cfreturn true />
    </cffunction>
</cfcomponent>
