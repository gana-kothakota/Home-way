<cfset tenant_details = application.accept_obj.accept_request(user_id=url.user_id)>
<cfoutput>#tenant_details#</cfoutput>
