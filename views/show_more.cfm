<cfparam  name="user_id" default="-1">
<cfquery name="edit" datasource="project">
    SELECT
    property_id,
    p_name from project.property_registration
   where property_registration.property_id= <cfqueryparam value="#user_id#" cfsqltype="CF_SQL_INTEGER">;
    </cfquery>
 <cfset output = true >
<cfoutput>#output#</cfoutput>