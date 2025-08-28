<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="t" uri="http://app.org/example/mytlds" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Show Work</title>
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
        </head>

        <body>

            <!-- model for initiate deal -->
            <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel"
                aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h1 class="modal-title fs-5" id="exampleModalLabel">Deal Initiate</h1>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <form action="request_deal.do" method="post">
                                <input type="hidden" name="work_id" value="${work.workId}">
                                <div class="mb-3">
                                    <label for="title" class="form-label">Title</label>
                                    <input type="text" name="title" class="form-control" id="title" maxlength="50">
                                </div>
                                <div class="mb-3">
                                    <label for="description" class="form-label">Description</label>
                                    <textarea class="form-control" name="description" id="description" rows="5"
                                        maxlength="3000"></textarea>
                                </div>
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                <button type="submit" class="btn btn-primary">Request Send</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!-- model for initiate deal -->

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
                                <li class="breadcrumb-item"><a href="customer_dashboard.do">Customer(Dashboard)</a></li>
                                <li class="breadcrumb-item">Show Work</li>
                            </ol>
                        </nav>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-4">
                        <div id="carouselExampleControls" class="carousel slide" data-bs-ride="carousel">
                            <div class="carousel-inner">
                                <c:choose>
                                    <c:when test="${empty strarr}">
                                        <c:choose>
                                            <c:when test="${empty work.logo}">
                                                <img src="static/media/image/skill/${work.skill.skillId}.jpg" alt=""
                                                    srcset="" height="400px" class="d-block w-100">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="show_image.do?path=${work.imagePath}/logo/${work.logo}" alt=""
                                                    srcset="" height="400px" class="d-block w-100">
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="str" items="${strarr}" varStatus="n">
                                            <c:choose>
                                                <c:when test="${n.count == 1}">
                                                    <div class="carousel-item active">
                                                        <img src="show_image.do?path=${work.imagePath}/${str}"
                                                            height="400px" class="d-block w-100" alt="...">
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="carousel-item">
                                                        <img src="show_image.do?path=${work.imagePath}/${str}"
                                                            height="400px" class="d-block w-100" alt="...">
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <button class="carousel-control-prev" type="button"
                                data-bs-target="#carouselExampleControls" data-bs-slide="prev">
                                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Previous</span>
                            </button>
                            <button class="carousel-control-next" type="button"
                                data-bs-target="#carouselExampleControls" data-bs-slide="next">
                                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Next</span>
                            </button>
                        </div>
                    </div>
                    <div class="col-md-8 bg-success bg-opacity-10">
                        <div class="row">
                            <div class="col-md text-center">
                                <h3 class="fw-bolder">${work.title}</h3>
                            </div>
                        </div>
                        <div class="row mt-3">
                            <div class="col-md">
                                <table>
                                    <tbody>
                                        <tr class="fw-semibold fs-5">
                                            <th>Worker Name </th>
                                            <td>: ${work.user.name}</td>
                                        </tr>
                                        <tr class="fw-semibold fs-5">
                                            <th>Visiting Charge </th>
                                            <c:choose>
                                                <c:when test="${work.rate == 0}">
                                                    <td>: ---</td>
                                                </c:when>
                                                <c:otherwise>
                                                    <td>: ${work.rate}</td>
                                                </c:otherwise>
                                            </c:choose>
                                        </tr>
                                        <tr class="fw-semibold fs-5">
                                            <th>Discount </th>
                                            <c:choose>
                                                <c:when test="${work.discount == true}">
                                                    <td>: Yes</td>
                                                </c:when>
                                                <c:otherwise>
                                                    <td>: No</td>
                                                </c:otherwise>
                                            </c:choose>
                                        </tr>
                                        <tr class="fw-semibold fs-5">
                                            <th>Age </th>
                                            <td>: <t:age date="${work.user.dob}"></t:age>
                                            </td>
                                        </tr>
                                        <tr class="fw-semibold fs-5">
                                            <th>Gender </th>
                                            <td>: ${work.user.gender.name}</td>
                                        </tr>
                                        <tr class="fw-semibold fs-5">
                                            <th>Address </th>
                                            <td>: ${work.user.address}</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <div class="row mt-5">
                            <div class="col-md-3 m-auto">
                                <button type="button" class="btn btn-primary" data-bs-toggle="modal"
                                    data-bs-target="#exampleModal">
                                    Request for deal
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row mt-2">
                    <div class="col-md">
                        <ul class="nav nav-tabs" id="myTab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active fw-bolder fs-5" id="home-tab" data-bs-toggle="tab"
                                    data-bs-target="#home-tab-pane" type="button" role="tab"
                                    aria-controls="home-tab-pane" aria-selected="true">Description</button>
                            </li>
                            <li class="nav-item fw-bold fs-5" role="presentation">
                                <button class="nav-link" id="profile-tab" data-bs-toggle="tab"
                                    data-bs-target="#profile-tab-pane" type="button" role="tab"
                                    aria-controls="profile-tab-pane" aria-selected="false">Reviews</button>
                            </li>
                        </ul>
                    </div>
                </div>

                <div class="tab-content" id="myTabContent">
                    <div class="tab-pane fade show active" id="home-tab-pane" role="tabpanel" aria-labelledby="home-tab"
                        tabindex="0">
                        <div class="row mt-2 bg-secondary text-dark bg-opacity-25 rounded-4">
                            <div class="col-md fs-5 fw-semibold">
                                ${work.description}
                            </div>
                        </div>
                    </div>
                    <div class="tab-pane fade" id="profile-tab-pane" role="tabpanel" aria-labelledby="profile-tab"
                        tabindex="0">
                        <div class="row mt-2 mb-5 bg-dark bg-opacity-10 rounded-4">
                            <div class="col-md">
                                <c:forEach var="review" items="${reviews}">
                                    <div class="row mt-3 border border-secondary border-3 rounded-4">
                                        <div class="col-md">
                                            <p class="fw-semibold fs-5">Name : ${review.deal.user.name}</p>
                                            <p class="fw-semibold fs-4">Date : ${review.reviewDate}</p>
                                            <p class="fw-semibold fs-5">${review.message}</p>
                                            <img src="static/media/image/rating/<t:num n='${review.rating}' />.png"
                                                alt="">
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>