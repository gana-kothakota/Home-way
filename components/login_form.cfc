<cfcomponent>
    <cffunction name="login" access="public">
        <cfargument name="usr1" required="true" type="any">
        <cfargument name="pass1" required="true" type="any">
        
        <cfset username = arguments.usr1>
        <cfset pass = arguments.pass1>
        <cfset value = "false">
        
        <cfquery datasource="project" name="check">
            SELECT 
                reg.register_id,
                reg.user_name AS username,
                reg.full_name AS firstname,
                reg.full_name AS lastname,
                reg.phone,
                reg.email AS mail,
                rol.role_name,
                rol.role_id
            FROM 
                project.registration AS reg
            LEFT JOIN 
                project.role_mapping AS mapp 
                ON reg.register_id = mapp.register_id
            LEFT JOIN 
                project.rolemaste AS rol 
                ON mapp.role_id = rol.role_id
            WHERE 
                reg.user_name = <cfqueryparam value="#username#" cfsqltype="cf_sql_varchar"> 
                AND reg.password = <cfqueryparam value="#pass#" cfsqltype="cf_sql_varchar">
        </cfquery>
        
        <cfset recordValue = check.recordcount>
        
        <cfif recordValue GT 0>
            <cfif check.role_name eq "owner">
                <cfset value = "true">
            <cfelse>
                <cfset value = "false">
            </cfif>
            
            <cfset session.uname = check.username /> 
            <cfset session.role_name = check.role_name />
            <cfset session.role_id = check.role_id />
            <cfset session.register_id = check.register_id/>
        </cfif>
        
        <cfreturn value />
    </cffunction>
</cfcomponent>
