<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Document</title>
</head>
<link rel="stylesheet" href="	https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<style>

  #main-bg{
    background-image: url(static/media/image/sam_images/bg.jpg);
    height: 800px;
    background-size: cover;
    /* background-color: rgb(0, 0, 0); */

  }

  #login{
  height: 800px;
  border: 1px solid red;
  /* background-color: cornsilk; */
}

img{
  height: 700px;
  margin-left: 10px;
  width: fit-content;
}
#SignIn{
  font-size: 40px;
  margin-left: 70%;
}
#SignUp{
  font-size: 70px;
  margin-left: 70%;
}
.card{
  height: 500px;
  margin-left:30% ;
  margin-right: 20%;

  padding-top: 0%;
  margin-right: auto;
  background-color: rgb(213, 235, 238);
  text-align: center;
  font-size: 100px;
  font-weight: bold; 
  border: 2px solid black;
}

  #caption{
  /* font-size: 100px; */
  font-family: 'Times New Roman', Times, serif;
  animation-name: example;
  animation-duration: 4s;
  animation-iteration-count: infinite;
  color: rgb(120, 193, 193);
  text-align: center;
  /* margin-top: 5%; */
}

#welcome{

  font-size: 80px;
  font-family: 'Times New Roman', Times, serif;
  color: azure;
 text-align: center;

}

.btn-danger{
    font-size: 50px;
    margin-left: 80%;
  }

  @keyframes example {
  0%   {font-size: 100px;}
  100% {font-size: 250px;}
}

#tagline{
  font-size: 30px;
  font-family: 'Times New Roman', Times, serif;
  color: rgb(203, 206, 235);
}



#footer{
  height: 500px;
  background-color: rgb(167, 167, 249);
}

.card:hover{
             box-shadow: 10px 10px 5px 12px rgb(141, 187, 202);
        }


</style>
<body>


  <div id="main-bg">


    <nav class="navbar navbar-expand-lg bg-body-tertiary">
      <div class="container-fluid">
        <a class="navbar-brand" href="#">WorkSphere</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
          <ul class="navbar-nav me-auto mb-2 mb-lg-0">
            <li class="nav-item">
              <a class="nav-link active" aria-current="page" href="index.jsp">Home</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#">Link</a>
            </li>
            <li class="nav-item dropdown">
              <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                Services
              </a>
              <ul class="dropdown-menu">
                <li><a class="dropdown-item" href="#">Plumber</a></li>
                <li><a class="dropdown-item" href="#">Electrician</a></li>
                <li><hr class="dropdown-divider"></li>
                <li><a class="dropdown-item" href="#">more...</a></li>
              </ul>
            </li>
            <li class="nav-item">
              <a class="nav-link disabled" aria-disabled="true"></a>
            </li>
          </ul>
          <form class="d-flex" role="search">
            <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search">
            <button class="btn btn-outline-success" type="submit">Search</button>
          </form>

          
        </div>
      </div>
    </nav>

    <div>

      <div id="welcome">Welcome To</div>
      <div id="caption">WorkSphere</div>
      <div id="tagline">Your one-step solution <br> for a connected ecosystem that <br> seamlessly bridges workers and clients.
        
        <br>
        <a href="SignupSupport.jsp" class="btn btn-danger" tabindex="-1" role="button" aria-disabled="true">JoinUs</a>

    </div>
  </div>
  </div>

  <!-- ----------------login------------------------------------------------ -->
<div id="login">

  <table>
    <tr>

      <td>   <img src="static/media/image/sam_images/Animation - .gif" alt=""> 



        <td>
        
          <div class="card grid:2" style="width: 18rem ">
          <img src="static/media/image/client-removebg-preview.png" class="card-img-top" alt="10">
          <div class="card-body">
            <h5 class="card-title">Client</h5>
            <p class="card-text"></p>
            <a href="login.do?role_id=2" class="btn btn-primary">Login</a>
          </div>
        </div>
      
      </td>
        <td>
        
          <div class="card grid:2" style="width: 18rem ">
          <img src="static/media/image/sam_images/vector-users-icon-removebg-preview.png" class="card-img-top" alt="...">
          <div class="card-body">
            <h5 class="card-title">Employee</h5>
            <p class="card-text"></p>
            <a href="login.do?role_id=1" class="btn btn-primary">Login</a>
          </div>
        </div>
      
      </td>
      
    </tr>
  </table>
</div>


<!-- ----------------Footer---------------------------------------------------------------------- -->


<div id="footer">

</div>
  
</body>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
<script>
  

  let x = document.querySelector("btn-danger")
  
</script>
</html>