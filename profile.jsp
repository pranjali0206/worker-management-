<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Profile ${user.name}</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">

    </head>

    <body>
        <div class="container">
            <div class="row">
                <div class="col mb-2" style="background-color: rgb(129, 164, 213)">
                    <%@ include file="header.jsp" %>
                </div>
            </div>

            <div class="row my-4 px-5">
                <div class="col">
                    <nav>
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                            <li class="breadcrumb-item">
                                <c:choose>
                                    <c:when test="${user.role.roleId == 1}">
                                        <a href="worker_dashboard.do">Worker(Dashboard)</a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="customer_dashboard.do">Customer(Dashboard)</a>
                                    </c:otherwise>
                                </c:choose>
                            </li>
                            <li class="breadcrumb-item">Profile ${user.name}</li>
                        </ol>
                    </nav>
                </div>
            </div>

            <div class="row border border-danger">
                <div class="col">
                    <c:choose>
                        <c:when test="${empty user.profileImg}">
                            <img class="mb-2" src="static/media/image/user-solid.svg" height="150px" alt="" srcset="">
                        </c:when>
                        <c:otherwise>
                            <c:choose>
                                <c:when test="${user.role.roleId == 1}">
                                    <img class="rounded my-2" src="show_image.do?path=WEB-INF/uploads/worker/${user.email}/logo/${user.profileImg}" height="150px">
                                </c:when>
                                <c:otherwise>
                                    <img class="rounded my-2" src="show_image.do?path=WEB-INF/uploads/customer/${user.email}/logo/${user.profileImg}" height="150px">
                                </c:otherwise>
                            </c:choose>
                        </c:otherwise>
                    </c:choose>
                    <form action="upload_logo.do" method="post" enctype="multipart/form-data">
                        <input type="file" name="profile_img" accept="image/png, image/jpeg, image/jpg">
                        <button type="submit">
                            <svg width="25px" height="25px" viewBox="0 0 512 512" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path
                                    d="M384 224V408C384 413.253 382.965 418.454 380.955 423.307C378.945 428.16 375.999 432.57 372.284 436.284C368.57 439.999 364.16 442.945 359.307 444.955C354.454 446.965 349.253 448 344 448H104C93.3913 448 83.2172 443.786 75.7157 436.284C68.2143 428.783 64 418.609 64 408V168C64 157.391 68.2143 147.217 75.7157 139.716C83.2172 132.214 93.3913 128 104 128H271.48"
                                    stroke="currentColor" stroke-width="32" stroke-linecap="round" stroke-linejoin="round">
                                </path>
                                <path
                                    d="M459.94 53.2503C458.479 51.6447 456.707 50.3521 454.732 49.4504C452.757 48.5488 450.62 48.057 448.45 48.0047C446.28 47.9523 444.121 48.3406 442.105 49.1459C440.089 49.9513 438.257 51.157 436.72 52.6903L424.35 65.0003C422.851 66.5004 422.009 68.5345 422.009 70.6553C422.009 72.7761 422.851 74.8102 424.35 76.3103L435.69 87.6303C436.433 88.3771 437.317 88.9697 438.29 89.3741C439.263 89.7785 440.306 89.9866 441.36 89.9866C442.414 89.9866 443.457 89.7785 444.43 89.3741C445.403 88.9697 446.287 88.3771 447.03 87.6303L459.09 75.6303C465.19 69.5403 465.76 59.6203 459.94 53.2503Z"
                                    fill="currentColor">
                                </path>
                                <path
                                    d="M399.34 90.0001L218.82 270.2C217.726 271.29 216.93 272.644 216.51 274.13L208.16 299C207.96 299.675 207.946 300.391 208.119 301.073C208.292 301.756 208.647 302.378 209.144 302.876C209.642 303.374 210.265 303.728 210.947 303.901C211.629 304.074 212.345 304.06 213.02 303.86L237.87 295.51C239.357 295.09 240.71 294.295 241.8 293.2L422 112.66C423.667 110.975 424.603 108.7 424.603 106.33C424.603 103.96 423.667 101.685 422 100L412.05 90.0001C410.363 88.3178 408.078 87.373 405.695 87.373C403.313 87.373 401.027 88.3178 399.34 90.0001Z"
                                    fill="currentColor">
                                </path>
                            </svg>
                        </button>
                    </form>
                </div>
            </div>

        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>