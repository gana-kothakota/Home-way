<cfcomponent>
    <cffunction name="shown" access="public">
        <cfargument name="user_id" type="any" required="true">
        <cfquery name="edit" datasource="project">
            SELECT
                pr.property_id,
                pr.p_name,
                pr.p_type,
                pr.rent,
                pr.facility,
                pr.vacant,
                pr.p_only,
                pr.city,
                pr.p_state,
                pr.image_path,
                pr.address AS property_address,
                r.register_id,
                r.user_name,
                r.full_name,
                r.email,
                r.phone,
                r.alt_phone,
                r.address AS owner_address,
                rm.role_id
            FROM
                project.property_registration pr
            LEFT JOIN
                project.registration r ON pr.owner_id = r.register_id
            LEFT JOIN
                project.role_mapping rm ON r.register_id = rm.register_id
            WHERE pr.property_id = <cfqueryparam value="#arguments.user_id#" cfsqltype="CF_SQL_INTEGER">
        </cfquery> 
        <cfreturn edit>
    </cffunction>
</cfcomponent>
