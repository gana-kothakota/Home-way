<cfparam  name="user_id" default="-1">
<cfquery name="delete" datasource="project">
    DELETE FROM project.request
WHERE  request_id = <cfqueryparam value="#user_id#" cfsqltype="cf_sql_integer">
 </cfquery>
<cfset output = true >
<cfoutput>#output#</cfoutput>