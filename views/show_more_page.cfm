<cfparam name="id" default="-11">
<cfset userId = #session.register_id#/>
<!--- <cfoutput>#userId#</cfoutput> --->
<!--- <cfoutput>#id#</cfoutput> --->
<html>

<head>
    <link rel="stylesheet" href="../bootstrap/bootstrap.min.css">
    <link href="../bootstrap/fonts.googleapis.com.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/property_information.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
</head>

<body style="background: grey;">
    <div id="more" class="search-results">
        <div class="container mt-4">
            <!-- Card 2 -->
            <div class="card mb-4">
                <div class="row no-gutters">
                </div>
            </div>
        </div>
    </div>
    
    <!--- <button onclick="book_property(<cfoutput>#userId#</cfoutput>)">Book property</button>
    <button>Message</button> --->
    <script src="../js/jq.js"/></script>
    <script src="../js/property_information.js"/></script>
</body>

</html>
