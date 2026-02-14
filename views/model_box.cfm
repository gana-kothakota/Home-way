<cfparam name="user_id" default="-1">
<cfquery name="edit" datasource="project">
    SELECT property_id, p_name, p_type, rent, facility, vacant, p_only, city, p_state, image_path, address
    FROM project.property_registration 
    WHERE property_id= <cfqueryparam value="#user_id#" cfsqltype="CF_SQL_INTEGER">;
</cfquery>
<cfoutput>
<div class="modal-dialog" role="document">
    <div class="modal-content">
        <div class="modal-header">
            <h5 class="modal-title" id="exampleModalLabel">Property Details</h5>
            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
            </button>
        </div>
        <div class="modal-body">
            <main class="col-md-10" id="main">
                <section class="spacethis">
                    <form class="form-container">
                        <fieldset>
                            <legend>Property Registration</legend>

                            <div id="form" class="form-row">
                                <div class="form-group col-md-6">
                                    <label for="name_p" id="name">Name of the property</label>
                                    <input type="text" id="name_p" class="form-control" value="#edit.p_name#" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label for="type">Type of property</label>
                                    <select id="type" class="form-control">
                                        <option value="" selected disabled hidden>#edit.p_type#</option>
                                        <option value="Boys Hostel">Boys Hostel</option>
                                        <option value="Girls Hostel">Girls Hostel</option>
                                        <option value="1BHK">1BHK</option>
                                        <option value="2BHK">2BHK</option>
                                        <option value="3BHK">3BHK</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label for="rent">Rent</label>
                                    <input type="text" id="rent" class="form-control" value="#edit.rent#" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label for="facility">Facility</label>
                                    <input type="text" id="facility" class="form-control" value="#edit.facility#" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label for="vacant">Vacant</label>
                                    <select id="vacant" class="form-control">
                                        <option value="" selected disabled hidden>#edit.vacant#</option>
                                        <option value="vacant">Vacant</option>
                                        <option value="occupied">Occupied</option>
                                    </select>
                                </div>

                                <div class="form-group col-md-6">
                                    <label for="only">Only for</label>
                                    <select id="only" class="form-control">
                                        <option value="" selected disabled hidden>#edit.p_only#</option>
                                        <option value="Family">Family</option>
                                        <option value="Students">Students</option>
                                        <option value="Bachelors">Bachelors</option>
                                        <option value="Boys">Boys</option>
                                        <option value="Girls">Girls</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label for="city">City</label>
                                    <input type="text" id="city" class="form-control" value="#edit.city#" required>
                                </div>

                                <div class="form-group col-md-6">
                                    <label for="State">State</label>
                                    <input type="text" id="State" class="form-control" value="#edit.p_state#" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label for="file">Upload Image</label>
                                    <input id="file" type="file" class="form-control" name="file" value="#edit.image_path#">
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group col-md-12">
                                    <label for="address">Address</label>
                                    <input type="text" id="address" class="form-control" value="#edit.address#" required>
                                </div>
                            </div>
                        </fieldset>
                    </form>
                </section>
            </main>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn btn-warning" onclick="modify(#edit.property_id#)">Save changes</button>
        </div>
    </div>
</div>
</cfoutput>
