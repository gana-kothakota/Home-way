<cfparam  name="user_id" default="-1">
<cfquery name="delete" datasource="project">
    UPDATE project.booking
    SET status = <cfqueryparam value="Rejected" cfsqltype="cf_sql_varchar">
    WHERE booking_id = <cfqueryparam value="#user_id#" cfsqltype="cf_sql_integer">
 </cfquery>
<cfset output = true >
<cfoutput>#output#</cfoutput>