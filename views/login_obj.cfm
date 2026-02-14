<cfset password=(hash(url.pass, "md5", "UTF-8"))/>
<cfset login_user=application.login_object.login(usr1=url.user,pass1=password)>
<cfoutput>#login_user#</cfoutput>