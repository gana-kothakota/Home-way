<cfcomponent output="false">
	<cfset this.name='login'/>
	<cfset this.sessionManagement ='true'/>
	<cfset this.sessionTimeout = createTimeSpan( 0, 0, 30, 0 )/>
	<cffunction name="onApplicationStart" returntype="boolean">
		<cfset application.registration_object = createObject("component","components/registration_form")>
		<cfset application.login_object = createObject("component","components/login_form")>
		<cfset application.see_more_obj = createObject("component","components/property_information")>
	    <cfset application.accept_obj = createObject("component","components/accept_request")>
		<cfreturn true/>
	</cffunction>
</cfcomponent>