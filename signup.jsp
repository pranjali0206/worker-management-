<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title># WMA SignUp</title>
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
    />
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <style>


      .message {
        display: none;
      }

      body{
        background-image: url(static/media/image/sam_images/Signupbg.png);
        background-size: cover;
        
      }
      #main-form{
        border: 2px solid red;
      }
    </style>
  </head>

  <body>

    
    <div class="container">
      <div class="row">
        <div class="col" style= "background-color: rgb(229, 239, 252)">
          <%@ include file="header.jsp" %>
        </div>
      </div>

      <div  class="row justify-content-center">
        <div  class=" main-form col-md-4 mt-5 border  p-5 pb-4">
          <h3 class="text-secondary mb-5">
            <c:choose>
              <c:when test="${param.role_id==1}"> Worker </c:when>
              <c:otherwise> Client </c:otherwise>
            </c:choose >
            SignUp
          </h3>
          <form action="signup.do" id="signup_form" method="POST">
            <input
              type="hidden"
              name="role_id"
              id="role_id"
              value="${param.role_id}"
            />
            <div class="mb-3">
              <label for="name" class="form-label fs-5 fw-semibold text-primary"
                >Full Name</label
              >
              <input
                type="text"
                class="form-control fs-5"
                name="name"
                id="name"
                value="${param.name_value}"
              />
              <small class="text-danger message" id="name_err_msg"
                >Enter Valid Name...</small
              >
              <c:if test="${not empty param.name_err_message}">
                <small class="text-danger" id="name_err_msg1"
                  >Enter Valid Name...</small
                >
              </c:if>
            </div>
            <div class="mb-3">
              <label
                for="email"
                class="form-label fs-5 fw-semibold text-primary"
                >Email</label
              >
              <input
                type="email"
                class="form-control fs-5"
                name="email"
                id="email"
                value="${param.email_value}"
              />
              <small class="text-danger message" id="email_err_msg"
                >Enter Valid Email...</small
              >
              <c:if test="${not empty param.email_err_message}">
                <small class="text-danger" id="email_err_msg2"
                  >Enter Valid Email...</small
                >
              </c:if>
              <c:if test="${not empty param.email_already}">
                <small class="text-danger" id="email_err_msg1"
                  >Email Already have...</small
                >
              </c:if>
            </div>

            <div class="mb-3">
              <label
                for="password"
                class="form-label fs-5 fw-semibold text-primary"
                >Password</label
              >
              <input
                type="password"
                class="form-control fs-5"
                name="password"
                id="password"
                value="${param.password_value}"
              />
              <small class="text-danger message" id="password_err_msg"
                >Password is atleast AtoZ, atoz, 0to9,@,#,$,_</small
              >
              <c:if test="${not empty param.password_err_message}">
                <small class="text-danger" id="password_err_msg1"
                  >Password is atleast AtoZ, atoz, 0to9,@,#,$,_</small
                >
              </c:if>
            </div>

            <div class="mb-3">
              <label
                for="gender_id"
                class="form-label fs-5 fw-semibold text-primary"
                >Gender</label
              >
              <select name="gender_id" id="gender_id" class="form-select fs-5">
                <option value="0">Gender</option>
                <c:forEach var="gender" items="${genders}">
                  <c:choose>
                    <c:when test="${param.gender_value == gender.genderId}">
                      <option selected value="${gender.genderId}">
                        ${gender.name}
                      </option>
                    </c:when>
                    <c:otherwise>
                      <option value="${gender.genderId}">${gender.name}</option>
                    </c:otherwise>
                  </c:choose>
                </c:forEach>
              </select>
              <small class="text-danger message" id="gender_err_msg"
                >Select Valid Gender...</small
              >
              <c:if test="${not empty param.gender_err_message}">
                <small class="text-danger" id="gender_err_msg1"
                  >Select Valid Gender...</small
                >
              </c:if>
            </div>

            <div class="mb-3">
              <label for="dob" class="form-label fs-5 fw-semibold text-primary"
                >DOB</label
              >
              <input
                type="date"
                class="form-control fs-5"
                name="dob"
                id="dob"
                value="${param.dob_value}"
              />
              <small class="text-danger message" id="dob_err_msg"
                >18<sup>&plus;</sup> Age Required</small
              >
              <c:if test="${not empty param.dob_err_message}">
                <small class="text-danger" id="dob_err_msg1"
                  >18<sup>&plus;</sup> Age Required</small
                >
              </c:if>
            </div>

            <div class="mb-4">
              <label
                for="address"
                class="form-label fs-5 fw-semibold text-primary"
                >Address</label
              >
              <textarea
                name="address"
                id="address"
                rows="4"
                col="80"
                class="form-control"
                placeholder="${param.address_value}"
              ></textarea>
              <small class="text-danger message" id="address_err_msg"
                >Enter valid address more than 10 character...</small
              >
              <c:if test="${param.address_err_message == 1}">
                <small class="text-danger" id="address_err_msg1"
                  >Enter valid address more... than 10 character...</small
                >
              </c:if>
            </div>

            <div class="mb-3">
              <label
                for="city_id"
                class="form-label fs-5 fw-semibold text-primary"
                >City</label
              >
              <select name="city_id" id="city_id" class="form-select fs-5">
                <option value="0">City</option>
                <c:forEach var="city" items="${cities}">
                  <c:choose>
                    <c:when test="${param.city_value == city.cityId}">
                      <option selected value="${city.cityId}">
                        ${city.name}(${city.state.name})
                      </option>
                    </c:when>
                    <c:otherwise>
                      <option value="${city.cityId}">
                        ${city.name}(${city.state.name})
                      </option>
                    </c:otherwise>
                  </c:choose>
                </c:forEach>
              </select>
              <small class="text-danger message" id="city_err_msg"
                >Select Valid City...</small
              >
              <c:if test="${not empty param.city_err_message}">
                <small class="text-danger" id="city_err_msg1"
                  >Select Valid City...</small
                >
              </c:if>
            </div>
            <div class="mb-3">
              <label
                for="contact"
                class="form-label fs-5 fw-semibold text-primary"
                >Contact</label
              >
              <input
                type="number"
                class="form-control fs-5"
                name="contact"
                id="contact"
                value="${param.contact_value}"
              />
              <small class="text-danger message" id="contact_err_msg"
                >Enter Valid Contact Number...</small
              >
              <c:if test="${not empty param.contact_err_message}">
                <small class="text-danger" id="contact_err_msg1"
                  >Enter Valid Contact Number...</small
                >
              </c:if>
            </div>
            <div
              class="g-recaptcha"
              data-sitekey="6LcEN8spAAAAAHF4IPlqSoZT9_XkYu7PLka99jAQ"
            ></div>
            <div>
              <button
                type="submit"
                class="btn btn-primary btn-lg mt-3"
                id="btn"
              >
                SignUp
              </button>
            </div>
          </form>

          <div class="row mt-5">
            <div class="col-md-6">
              <a
                href="login.do?role_id=${param.role_id}"
                class="btn btn-warning"
                >LogIn</a
              >
            </div>
          </div>
        </div>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
     
        <script>
            const signup_form = document.querySelector("#signup_form");

            const name_err_msg = document.querySelector("#name_err_msg");
            const name_err_msg1 = document.querySelector("#name_err_msg1");
            const email_err_msg = document.querySelector("#email_err_msg");
            const email_err_msg1 = document.querySelector("#email_err_msg1");
            const email_err_msg2 = document.querySelector("#email_err_msg");
            const password_err_msg = document.querySelector("#password_err_msg");
            const password_err_msg1 = document.querySelector("#password_err_msg1");
            const gender_err_msg = document.querySelector("#gender_err_msg");
            const gender_err_msg1 = document.querySelector("#gender_err_msg1");
            const dob_err_msg = document.querySelector("#dob_err_msg");
            const dob_err_msg1 = document.querySelector("#dob_err_msg1");
            const city_err_msg = document.querySelector("#city_err_msg");
            const city_err_msg1 = document.querySelector("#city_err_msg1");
            const contact_err_msg = document.querySelector("#contact_err_msg");
            const contact_err_msg1 = document.querySelector("#contact_err_msg1");
            const address_err_msg = document.querySelector("#address_err_msg");
            const address_err_msg1 = document.querySelector("#address_err_msg1");

            const name = document.querySelector("#name");
            const email = document.querySelector("#email");
            const password = document.querySelector("#password");
            const gender_id = document.querySelector("#gender_id");
            const dob = document.querySelector("#dob");
            const city_id = document.querySelector("#city_id");
            const contact = document.querySelector("#contact");
            const address = document.querySelector("#address");
            address.defaultValue = address.placeholder;

            const namePattern = new RegExp(/^[a-zA-Z][a-zA-Z_ ]*$/);
            const emailPattern = new RegExp(/^[0-9a-zA-Z][0-9A-Za-z_.]*@[a-zA-Z0-9]+\.[a-zA-Z0-9-.]+$/);
            const passwordPattern = new RegExp(/^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[_#@$])[a-zA-Z0-9*_#@!~^$]{8,12}$/);
            const contactPattern = new RegExp(/^[6-9][0-9]{9}$/);
            // const addressPattern = new RegExp(/^(?![ ,/])(?!.*[ ,/]{2})(?!.*[ ,/]$)[a-zA-Z0-9][a-zA-Z0-9 ,/]{8,249}[a-zA-Z0-9]$/);

            // ******** Focus ***********************
            name.addEventListener('focus', (e) => {
                name_err_msg.style.display = 'none';
                name_err_msg1.style.display = 'none';
            })

            email.addEventListener('focus', (e) => {
                email_err_msg.style.display = 'none';
                email_err_msg1.style.display = 'none';
                email_err_msg2.style.display = 'none';
            })

            password.addEventListener('focus', (e) => {
                password_err_msg.style.display = 'none';
                password_err_msg1.style.display = 'none';
            })

            gender_id.addEventListener('focus', (e) => {
                gender_err_msg.style.display = 'none';
                gender_err_msg1.style.display = 'none';
            })

            dob.addEventListener('focus', (e) => {
                dob_err_msg.style.display = 'none';
                dob_err_msg1.style.display = 'none';
            })

            city_id.addEventListener('focus', (e) => {
                city_err_msg.style.display = 'none';
                city_err_msg1.style.display = 'none';
            })

            contact.addEventListener('focus', (e) => {
                contact_err_msg.style.display = 'none';
                contact_err_msg1.style.display = 'none';
            })

            address.addEventListener('focus', (e) => {
                address_err_msg.style.display = 'none';
                address_err_msg1.style.display = "none";
            })

            // ******** Blur *******************
            function match(pattern,value) {
                return (pattern.test(value))
            }

            name.addEventListener('blur', (e) => {
                if (!match(namePattern,name.value)) {
                    name_err_msg.style.display = 'inline';
                }
            })

            email.addEventListener('blur', (e) => {
                if (!emailPattern.test(email.value)) {
                    email_err_msg.style.display = 'inline';
                }
            })

            password.addEventListener('blur', (e) => {
                if (!passwordPattern.test(password.value)) {
                    password_err_msg.style.display = 'inline';
                }
            })

            contact.addEventListener('blur', (e) => {
                if (!contactPattern.test(contact.value)) {
                    contact_err_msg.style.display = 'inline';
                }
            })

            gender_id.addEventListener('blur', (e) => {
                if (gender_id.value == 0) {
                    gender_err_msg.style.display = 'inline';
                }
            })

            city_id.addEventListener('blur', (e) => {
                if (city_id.value == 0) {
                    city_err_msg.style.display = 'inline';
                }
            })

            // address.addEventListener('blur', (e) => {
            //     if (!addressPattern.test(address.value)) {
            //         address_err_msg.style.display = 'inline';
            //     }
            // })

            dob.addEventListener('blur', (e) => {
                let dobInput = dob.value;

                const dob1 = new Date(dobInput);
                const today = new Date();
                let age = today.getFullYear() - dob1.getFullYear();
                const monthDifference = today.getMonth() - dob1.getMonth();
                const dayDifference = today.getDate() - dob1.getDate();

                if (monthDifference < 0 || (monthDifference === 0 && dayDifference < 0)) {
                    age--;
                }

                if (age < 18) {
                    dob_err_msg.style.display = 'inline';
                }
            })

            signup_form.addEventListener('submit', (e) => {
                e.preventDefault();
                let flag = true;

                if (!namePattern.test(name.value)) {
                    name_err_msg.style.display = 'inline';
                    flag = false;
                }

                if (!emailPattern.test(email.value)) {
                    email_err_msg.style.display = 'inline';
                    flag = false;
                }

                if (!passwordPattern.test(password.value)) {
                    password_err_msg.style.display = 'inline';
                    flag = false;
                }

                if (!contactPattern.test(contact.value)) {
                    contact_err_msg.style.display = 'inline';
                    flag = false;
                }

                if (gender_id.value == 0) {
                    gender_err_msg.style.display = 'inline';
                    flag = false;
                }

                if (city_id.value == 0) {
                    city_err_msg.style.display = 'inline';
                    flag = false;
                }

                // if (!addressPattern.test(address.value)) {
                //     address_err_msg.style.display = 'inline';
                //     flag = false;
                // }

                let dobInput = dob.value;
                if (!dobInput) {
                    result.textContent = "Please select a date.";
                    return;
                }

                const dob1 = new Date(dobInput);
                const today = new Date();
                let age = today.getFullYear() - dob1.getFullYear();
                const monthDifference = today.getMonth() - dob1.getMonth();
                const dayDifference = today.getDate() - dob1.getDate();

                if (monthDifference < 0 || (monthDifference === 0 && dayDifference < 0)) {
                    age--;
                }

                if (age < 18) {
                    dob_err_msg.style.display = 'inline';
                }

                if (flag) {
                    signup_form.submit();
                }
            })
        </script>
         
  </body>
</html>
