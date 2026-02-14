<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Property Registration</title>
  <link rel="stylesheet" href="../css/registration.css"/>
  <link rel="stylesheet" href="../bootstrap/bootstrap.min.css"/>
  <script src="../js/jq.js"></script>
  <script src="../js/property.js"></script>
  <script src="../bootstrap/slim.min.js"></script>
  <script src="../bootstrap/popper.min.js"></script>
  <script src="../bootstrap/bootstrap.min.js"></script>
  <script src="https://kit.fontawesome.com/1286de7a92.js" crossorigin="anonymous"></script>
  <style>
    .form-container {
      background-color: #D5B895;
      padding: 20px;
      border-radius: 10px;
    }
  </style>
</head>
<body>
  <div class="container mt-5">
    <form class="form-container">
      <fieldset>
        <legend>Property Registration</legend>

        <div class="form-row" data-id=''>
          <div class="form-group col-md-6">
            <label for="name_p">Name of the property</label>
            <input type="text" id="name_p" class="form-control" placeholder="Enter property name" required>
          </div>
          <div class="form-group col-md-6">
            <label for="type">Type of property</label>
            <select id="type" class="form-control">
              <option value="" selected disabled hidden>Choose here</option>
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
            <input type="text" id="rent" class="form-control" placeholder="Enter rent amount" required>
          </div>
          <div class="form-group col-md-6">
            <label for="facility">Facility</label>
            <input type="text" id="facility" class="form-control" placeholder="Enter facility details" required>
          </div>
        </div>

        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="vacant">Vacant</label>
            <select id="vacant" class="form-control">
              <option value="" selected disabled hidden>Choose here</option>
              <option value="vacant">Vacant</option>
              <option value="occupied">Occupied</option>
            </select>
          </div>

          <div class="form-group col-md-6">
            <label for="only">Only for</label>
            <select id="only" class="form-control">
              <option value="" selected disabled hidden>Choose here</option>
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
            <input type="text" id="city" class="form-control" placeholder="Enter city" required>
          </div>

          <div class="form-group col-md-6">
            <label for="State">State</label>
            <input type="text" id="State" class="form-control" placeholder="Enter state" required>
          </div>
        </div>

        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="file">Upload Image</label>
            <input id="file" type="file" class="form-control" name="file">
          </div>
        </div>

        <div class="form-row">
          <div class="form-group col-md-12">
            <label for="address">Address</label>
            <input type="text" id="address" class="form-control" placeholder="Enter address" required>
          </div>
        </div>

        <button type="button" id="click" class="btn btn-success">Submit</button>
      </fieldset>
    </form>
  </div>

  <script type="text/javascript" src="https://code.jquery.com/jquery-3.2.1.min.js"></script>
</body>
</html>
