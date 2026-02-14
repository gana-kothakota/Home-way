
<cfparam  name="tenant_id" default="-1">
<cfparam  name="property_id" default="-1">
<cfparam  name="message" default="">
<cfquery datasource="project" name="inserting">
	INSERT INTO project.comment(
                tenant_id,
                property_id,
                messages
        )
        VALUES
        (
                <cfqueryparam cfsqltype="cf_sql_integer" value="#trim(tenant_id)#">,
                <cfqueryparam cfsqltype="cf_sql_integer" value="#trim(property_id)#">,
                <cfqueryparam cfsqltype="cf_sql_varchar" value="#trim(message)#">
        )
</cfquery>
<cfset output = true >
<cfoutput>#output#</cfoutput>