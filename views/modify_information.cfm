<cfparam name="form.name" default="">
<cfparam name="form.type" default="">
<cfparam name="form.rent" default="">
<cfparam name="form.facility" default="">
<cfparam name="form.vacant" default="">
<cfparam name="form.only" default="">
<cfparam name="form.city" default="">
<cfparam name="form.State" default="">
<cfparam name="form.address" default="">
<cfparam name="form.uploadfile" default="">
<cfparam name="form.property_id" default="-1">

<cfset uploadDirectory = "C:\ColdFusion2023\cfusion\wwwroot\task\media">
<cffile action="upload" filefield="uploadfile" destination="#uploadDirectory#" nameconflict="makeunique">

<cfif cffile.fileWasSaved>
    <cfset imageName = cffile.serverfile>
    <!-- Insert into database -->
    <cfquery datasource="project" name="update">
   UPDATE project.property_registration
   SET 
            p_name= <cfqueryparam value="#form.name#" cfsqltype="cf_sql_varchar">,
            p_type= <cfqueryparam value="#form.type#" cfsqltype="cf_sql_varchar">,
            rent=  <cfqueryparam value="#form.rent#" cfsqltype="cf_sql_varchar">,
            facility= <cfqueryparam value="#form.facility#" cfsqltype="cf_sql_varchar">,
            vacant=<cfqueryparam value="#form.vacant#" cfsqltype="cf_sql_varchar">,
            p_only=<cfqueryparam value="#form.only#" cfsqltype="cf_sql_varchar">,
            city=<cfqueryparam value="#form.city#" cfsqltype="cf_sql_varchar">,
            p_state=<cfqueryparam value="#form.State#" cfsqltype="cf_sql_varchar">,
            image_path=<cfqueryparam value="#imageName#" cfsqltype="cf_sql_varchar">,
            address=<cfqueryparam value="#form.address#" cfsqltype="cf_sql_varchar">
            where property_id= <cfqueryparam value="#form.property_id#" cfsqltype="CF_SQL_INTEGER"> 
    </cfquery>
    <cfset response = { "success": true }>
<cfelse>
    <cfset response = { "success": false, "error": "File upload failed" }>
</cfif>

<cfcontent type="application/json">
<cfoutput>#serializeJSON(response)#</cfoutput>
