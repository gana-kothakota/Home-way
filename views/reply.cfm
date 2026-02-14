<cfparam  name="property_id" default="-1">
<cfparam  name="comment_id" default="-1">
<cfparam  name="replay" default="">
<!--- query for update the comment table at the place of reply --->
<cfquery name="reply" datasource="project">
    UPDATE project.comment
    SET reply = <cfqueryparam value="#replay#" cfsqltype="cf_sql_varchar">
    WHERE property_id = <cfqueryparam value="#property_id#" cfsqltype="cf_sql_integer"> and comment_id = <cfqueryparam value="#comment_id#" cfsqltype="cf_sql_integer">
</cfquery>
<cfset output = true >
<cfoutput>#output#</cfoutput>