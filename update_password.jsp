<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title># WMA Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md" style="background-color: rgb(129, 164, 213)">
                <%@ include file="header.jsp" %>
            </div>
        </div>

        <div class="row justify-content-center">
            <div class="col-md-4 mt-5 border border-secondary rounded p-5 pb-4">
                <h3 class="text-secondary mb-5">                    
                    <c:choose>
                        <c:when test="${param.role_id==1}">
                            Worker
                        </c:when>
                        <c:otherwise>
                            Client
                        </c:otherwise>
                    </c:choose> Update Password 
                </h3>
                <form action="update_password.do" method="post">
                    <input type="hidden" name="role_id" id="role_id" value="${param.role_id}">
                    <input type="hidden" name="email" id="email" value="${param.email}">
                    <input type="hidden" name="verification_code" id="verification_code" value="${param.verification_code}">
                    <div class="mb-4">
                        <label for="password" class="form-label fs-5 fw-semibold text-primary">New Password</label>
                        <input type="password" class="form-control fs-5" name="password" id="password">
                    </div>
                    <div class="mb-4">
                        <label for="confirm_password" class="form-label fs-5 fw-semibold text-primary">Confirm Password</label>
                        <input type="password" class="form-control fs-5" name="confirm_password" id="confirm_password">
                        <c:if test="${not empty password_err_message}">
                            <small class="text-danger">${password_err_message}</small>
                        </c:if>
                    </div>                  
                    <div >
                        <button type="submit" class="btn btn-primary btn-lg" id="btn">Update</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>