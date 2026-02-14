
<cfparam  name="tenant_id" default="-1">
<cfparam  name="owner_id" default="-1">
<cfparam  name="day" default="">
<cfquery datasource="project" name="inserting">
	INSERT INTO project.booking(
                tenant_id,
                property_id,
                schedule
        )
        VALUES
        (
                <cfqueryparam cfsqltype="cf_sql_integer" value="#trim(tenant_id)#">,
                <cfqueryparam cfsqltype="cf_sql_integer" value="#trim(owner_id)#">,
                <cfqueryparam cfsqltype="cf_sql_date" value="#trim(day)#">

        )
</cfquery>
 <cfset output = true >
<cfoutput>#output#</cfoutput>