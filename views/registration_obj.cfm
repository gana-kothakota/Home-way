<!--- Hashing the password using md5  --->
<cfset password=(hash(url.password, "md5", "UTF-8"))/>
<cfset validatation=application.registration_object.valuesOfForm(username=url.username,fullname=url.fullname,email=url.email,phone=url.phone,alt_phone=url.alt_phone, password= password,address=url.address,role=url.role)>
<cfoutput>#validatation#</cfoutput>