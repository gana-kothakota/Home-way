<cfset userId = session.register_id />
<cfset show_more = application.see_more_obj.shown(user_id=url.user_id)>
<cfoutput>
    <cfloop query="show_more">
        <div class="col-md-4">
            <img src="../media/#show_more.image_path#" alt="#show_more.p_name#" class="card-img" alt="Dream Acres">
        </div>
        <div class="col-md-8">
            <div class="card-content">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h5 class="card-title">Property Details</h5>
                        <p class="card-text"><strong>#show_more.p_name#</strong></p>
                    </div>
                    <div>
                        <button class="btn btn-warning btn-sm" onclick="window.location.href='../index.cfm'">Close</button>
                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col-4">
                        <p class="card-text"><strong>Type:</strong> #show_more.p_type#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>Rent:</strong> #show_more.rent#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>Facility:</strong> #show_more.facility#</p>
                    </div>
                </div>
                <div class="row">
                    <div class="col-4">
                        <p class="card-text"><strong>Vacant:</strong> #show_more.vacant#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>City:</strong> #show_more.city#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>State:</strong> #show_more.p_state#</p>
                    </div>
                </div>
                <div class="row">
                    <div class="col-4">
                        <p class="card-text"><strong>Address:</strong> #show_more.property_address#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>Preferred Tenant:</strong> #show_more.p_only#</p>
                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col-4">
                        <h5 class="card-title">Owner Details</h5>
                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col-4">
                        <p class="card-text"><strong>Name:</strong> #show_more.full_name#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>Email:</strong> #show_more.email#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text" id="phone"><strong>Phone:</strong> #show_more.phone#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>Alternate Phone:</strong> #show_more.alt_phone#</p>
                    </div>
                    <div class="col-4">
                        <p class="card-text"><strong>Address:</strong> #show_more.owner_address#</p>
                    </div>
                </div>
                <hr>
                <div class="container">
                    <div class="row">
                        <div class="col-12">
                            <div class="d-flex flex-column flex-md-row justify-content-between align-items-center">
                                <cfif #show_more.vacant# eq 'vacant'>
                                    <div class="mb-2 mb-md-0">
                                        <input type="date" id="birthday" name="birthday" class="form-control">
                                    </div>
                                    <div class="mb-2 mb-md-0">
                                        <button onclick="book_property(#userId#)" class="btn btn-warning card-button">Schedule Visiting</button>
                                    </div>
                                </cfif>
                                <div class="mb-2 mb-md-0">
                                    <input id="input" type="text" class="form-control" placeholder="Add a comment">
                                </div>
                                <div class="mb-2 mb-md-0">
                                    <button onclick="comment_property(#userId#)" class="btn btn-warning card-button">Comment</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <hr>
                <label for="birthday"><strong>Comments:</strong></label>
                <div>
                    <cfquery name="review" datasource="project">
                        SELECT 
                            t.user_name AS tenant_name,
                            c.messages,
                            c.reply
                        FROM project.comment c
                        LEFT JOIN project.registration t ON c.tenant_id = t.register_id
                        WHERE c.property_id = <cfqueryparam value="#show_more.property_id#" cfsqltype="CF_SQL_INTEGER">
                    </cfquery>
                    <div class="row">
                        <div class="col-md-3">
                            <div class="comment">
                                <i class="fas fa-user"></i> <!-- Username Icon -->
                                <cfoutput><strong>User name</strong></cfoutput>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="comment">
                                <i class="fas fa-comment-alt"></i> <!-- Comment Icon -->
                                <cfoutput><strong>Comment</strong></cfoutput>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="comment">
                                <i class="fas fa-reply"></i> <!-- Reply Icon -->
                                <cfoutput><strong>Reply</strong></cfoutput>
                            </div>
                        </div>
                    </div>
                    <cfloop query="review">
                        <div class="row">
                            <div class="col-md-3">
                                <div class="comment">
                                    <cfoutput>#review.tenant_name#</cfoutput>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="comment">
                                    <cfoutput>#review.messages#</cfoutput>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="comment">
                                    <cfoutput>#review.reply#</cfoutput>
                                </div>
                            </div>
                        </div>
                        <hr>
                    </cfloop>
                </div>
            </div>
        </div>
    </cfloop>
</cfoutput>
