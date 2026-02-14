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
<cfparam name="form.roleId" default="-1">

<cfset uploadDirectory = "C:\ColdFusion2023\cfusion\wwwroot\task\media">
<cffile action="upload" filefield="uploadfile" destination="#uploadDirectory#" nameconflict="makeunique">

<cfif cffile.fileWasSaved>
    <cfset imageName = cffile.serverfile>
    <!-- Insert into database -->
    <cfquery datasource="project" result="insertResult">
        INSERT INTO project.property_registration (
            p_name,
            p_type,
            rent,
            facility,
            vacant,
            p_only,
            city,
            p_state,
            image_path,
            address,
            owner_id
        ) 
        VALUES (
            <cfqueryparam value="#form.name#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.type#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.rent#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.facility#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.vacant#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.only#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.city#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.State#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#imageName#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.address#" cfsqltype="cf_sql_varchar">,
            <cfqueryparam value="#form.roleId#" cfsqltype="cf_sql_integer">
        )
    </cfquery>
    <cfset response = { "success": true }>
<cfelse>
    <cfset response = { "success": false, "error": "File upload failed" }>
</cfif>

<cfcontent type="application/json">
<cfoutput>#serializeJSON(response)#</cfoutput>
