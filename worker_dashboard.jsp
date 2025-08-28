<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="t" uri="http://app.org/example/mytlds" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Worker Dashboard</title>
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
            <style>

                body{
                    background-color: beige;
                }
            </style>
        </head>

        <body>

            <!--  Work Modal  start -->
            <div class="modal" id="work_details_modal">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content p-5">
                        <div class="modal-header">
                            <h3 class="modal-title">Work Details</h3>
                            <button class="btn btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <form action="work.do" method="post" id="work_details_form">
                                <div class="mb-3">
                                    <label for="skill_id" class="form-label fs-5 fw-semibold">Skill</label>
                                    <select name="skill_id" id="skill_id" class="form-select fs-5">
                                        <option value="0">Skill</option>
                                        <c:forEach var="skill" items="${skills}">
                                            <option value="${skill.skillId}">${skill.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="mb-3">
                                    <label for="title" class="form-label">Work Title</label>
                                    <input type="text" name="title" id="title" autocomplete="off" maxlength="48"
                                        class="form-control">
                                </div>

                                <div class="mb-3">
                                    <label for="description" class="form-label">Work Description</label>
                                    <textarea name="description" rows="5" id="description"
                                        class="form-control"></textarea>
                                </div>

                                <div class="mb-3">
                                    <label for="rate" class="form-label">Visting Charge</label>
                                    <input type="text" name="rate" id="rate" autocomplete="off" class="form-control">
                                </div>

                                <div class="mb-3">
                                    <label for="rate" class="form-label">Discount Available</label>
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="discount" id="yes" value="1"
                                            checked>
                                        <label class="form-check-label" for="yes">
                                            YES
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="discount" id="no" value="0">
                                        <label class="form-check-label" for="no">
                                            NO
                                        </label>
                                    </div>
                                </div>
                                <input type="submit" class="btn btn-primary mt-3" value="Save Details">
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!--  Work Modal  end -->

            <body>
                <div class="container">
                    <div class="row">
                      <div class="col" style= "background-color: rgb(229, 239, 252)">
                        <%@ include file="header.jsp" %>
                      </div>
                    </div>

                <div class="row my-4">
                    <div class="col">
                        <nav>
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                                <li class="breadcrumb-item">Worker(Dashboard)</li>
                            </ol>
                        </nav>
                    </div>
                </div>
 
                <div class="row mb-5">
                    <div class="col-md">
                        <div class="row">
                            <div class="col-md">
                                <ul class="nav nav-tabs">
                                    <li class="nav-item"><button data-bs-toggle="tab" data-bs-target="#work_pane"
                                            class="nav-link active">Skill</button></li>
                                    <li class="nav-item"><button data-bs-toggle="tab" data-bs-target="#deal_pane"
                                            class="nav-link ">Deal</button></li>
                                    <li class="nav-item "><button data-bs-toggle="tab"
                                            data-bs-target="#request_deal_pane" class="nav-link">Requested Deal</button>
                                    </li>
                                    <li class="nav-item"><button data-bs-toggle="tab" data-bs-target="#chat_pane"
                                            class="nav-link">chat</button></li>
                                </ul>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md">
                                <div class="tab-content">
                                    <div class="tab-pane fade show active" id="work_pane">
                                        <div class="row">
                                            <div class="col-md text-end mt-4 pe-5">
                                                <button class="btn btn-primary" data-bs-toggle="modal"
                                                    data-bs-target="#work_details_modal">&plus; New Skill</button>
                                            </div>
                                        </div>

                                        <div class="row mt-3" id="row">
                                            <c:forEach var="work" items="${works}">
                                                <div class="col-md-3 mb-3">
                                                    <div class="card">
                                                        <div class="card_work" id="${work.workId}">
                                                            <c:choose>
                                                                <c:when test="${empty work.logo}">
                                                                    <img src="static/media/image/skill/${work.skill.skillId}.jpg"
                                                                        class="card-img-top d-block w-100"
                                                                        height="280rem" alt="...">
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <img src="show_image.do?path=WEB-INF/uploads/worker/${user.email}/${work.workId}/logo/${work.logo}"
                                                                        class="card-img-top d-block w-100"
                                                                        height="280rem" alt="...">
                                                                </c:otherwise>
                                                            </c:choose>
                                                            <div class="card-body border-top border-dark"
                                                                id="${work.workId}">
                                                                <h4 class="card-title fw-bold">
                                                                    <t:print value="${work.title}" num="22"></t:print>
                                                                </h4>
                                                            </div>
                                                        </div>
                                                        <p>
                                                        <form action="upload_logo_work.do" method="post"
                                                            enctype="multipart/form-data">
                                                            <input type="hidden" name="work_id" value="${work.workId}">
                                                            <input type="file" name="profile_img"
                                                                accept="image/png, image/jpeg, image/jpg">
                                                            <button type="submit">
                                                                <svg width="25px" height="25px" viewBox="0 0 512 512"
                                                                    fill="none" xmlns="http://www.w3.org/2000/svg">
                                                                    <path
                                                                        d="M384 224V408C384 413.253 382.965 418.454 380.955 423.307C378.945 428.16 375.999 432.57 372.284 436.284C368.57 439.999 364.16 442.945 359.307 444.955C354.454 446.965 349.253 448 344 448H104C93.3913 448 83.2172 443.786 75.7157 436.284C68.2143 428.783 64 418.609 64 408V168C64 157.391 68.2143 147.217 75.7157 139.716C83.2172 132.214 93.3913 128 104 128H271.48"
                                                                        stroke="currentColor" stroke-width="32"
                                                                        stroke-linecap="round" stroke-linejoin="round">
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
                                                        </p>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>

                                    </div>

                                    <div class="tab-pane  fade" id="deal_pane">
                                        <div class="row mt-3">
                                            <c:forEach var="deal" items="${deals}">
                                                <div class="col-md-3 mb-3">
                                                    <div class="card" id="${deal.dealId}">
                                                        <c:choose>
                                                            <c:when test="${empty deal.work.logo}">
                                                                <img src="static/media/image/skill/${deal.work.skill.skillId}.jpg"
                                                                    class="card-img-top d-block w-100" height="280rem"
                                                                    alt="...">
                                                            </c:when>
                                                            <c:otherwise>
                                                                <img src="show_image.do?path=WEB-INF/uploads/worker/${user.email}/${deal.work.workId}/logo/${deal.work.logo}"
                                                                    class="card-img-top d-block w-100" height="280rem"
                                                                    alt="...">
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <div class="card-body">
                                                            <h3 class="card-title fw-bold" title="${deal.title}">
                                                                <t:print value="${deal.title}" num="20"></t:print>
                                                            </h3>
                                                            <h5 class="mt-2"><span class="fw-semibold">Client Name :-
                                                                    <span>
                                                                        <t:print value="${deal.user.name}" num="13">
                                                                        </t:print>
                                                            </h5>
                                                            <a href="show_deal.do?deal_id=${deal.dealId}"
                                                                class="btn btn-primary">Show Deal</a>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </div>

                                    <div class="tab-pane fade" id="request_deal_pane">
                                        <div class="row mt-3">
                                            <c:forEach var="deal" items="${requestedDeals}">
                                                <div class="col-md-3 mb-3">
                                                    <div class="card" id="${deal.work.workId}">
                                                        <c:choose>
                                                            <c:when test="${empty deal.work.logo}">
                                                                <img src="static/media/image/skill/${deal.work.skill.skillId}.jpg"
                                                                    class="card-img-top d-block w-100" height="280rem"
                                                                    alt="...">
                                                            </c:when>
                                                            <c:otherwise>
                                                                <img src="show_image.do?path=${deal.work.imagePath}/logo/${deal.work.logo}"
                                                                    class="card-img-top d-block w-100" height="280rem"
                                                                    alt="...">
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <div class="card-body border-top border-dark">
                                                            <h3 class="card-title fw-bold">
                                                                <t:print value="${deal.title}" num="21"></t:print>
                                                            </h3>
                                                            <h5 class="mt-2"><span class="fw-semibold">Client Name :-
                                                                    <span>
                                                                        <t:print value="${deal.user.name}" num="13">
                                                                        </t:print>
                                                            </h5>
                                                            <a class="btn btn-primary"
                                                                href="show_request_deal.do?deal_id=${deal.dealId}">Show</a>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </div>

                                    <div class="tab-pane bg-secondary p-2 text-dark bg-opacity-25 fade border border-3 border-secondary rounded"
                                        id="chat_pane">
                                        <div class="d-flex align-items-start">
                                            <div class="nav flex-column nav-pills me-3" id="v-pills-tab" role="tablist"
                                                aria-orientation="vertical">
                                                <c:forEach var="deal" items="${deals}">
                                                    <button
                                                        class="nav-link border border-secondary rounded-3 mt-1 chat_btn fw-bolder"
                                                        id="v-pills-${deal.dealId}-tab" data-bs-toggle="pill"
                                                        data-bs-target="#v-pills-${deal.dealId}" type="button"
                                                        role="tab" aria-controls="v-pills-${deal.dealId}"
                                                        aria-selected="true" value="${deal.dealId}">
                                                        <t:print value="${deal.title}" num="30"></t:print>
                                                    </button>
                                                </c:forEach>
                                            </div>
                                            <div class="tab-content w-100" style="height: 67vh;"
                                                id="v-pills-tabContent">

                                                <c:forEach var="deal" items="${deals}">
                                                    <div class="tab-pane fade" id="v-pills-${deal.dealId}"
                                                        role="tabpanel" aria-labelledby="v-pills-${deal.dealId}-tab"
                                                        tabindex="0">
                                                        <div class="col ms-4 me-4">
                                                            <div class="row bg-secondary bg-gradient">
                                                                <h3>${deal.title}</h3>
                                                                <h5>${deal.user.name}</h5>
                                                            </div>
                                                            <div class="row bg-primary p-2 bg-opacity-10 fw-semibold bg-gradient overflow-scroll"
                                                                style="height: 46vh; " id="show_chat${deal.dealId}">
                                                            </div>
                                                            <div class="row bg-success p-2 text-dark bg-opacity-25">
                                                                <form action="#" method="post"
                                                                    id="form_chat_${deal.dealId}">
                                                                    <div class="input-group mb-3 input-group-lg">
                                                                        <input type="hidden" name="deal_id"
                                                                            id="deal_id_${deal.dealId}"
                                                                            value="${deal.dealId}">
                                                                        <input type="hidden" name="role_id"
                                                                            id="role_id_${deal.dealId}" value="1">
                                                                        <input type="text" class="form-control"
                                                                            id="message_${deal.dealId}"
                                                                            placeholder="Type Message"
                                                                            aria-label="Recipient's username"
                                                                            aria-describedby="basic-addon2"
                                                                            name="message">
                                                                        <button
                                                                            class="btn btn-outline-secondary btn_chat"
                                                                            type="button" id="button_chat"
                                                                            value="${deal.dealId}">Send</button>
                                                                    </div>
                                                                </form>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:forEach>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

            <script>
                const cards = document.querySelectorAll(".card_work");

                cards.forEach((card) => {
                    card.addEventListener('click', (e) => {
                        window.location = 'show_work.do?work_id=' + e.target.parentNode.id;
                    });
                });

                const work_details_modal = document.querySelector("#work_details_modal");
                work_details_modal.addEventListener("hidden.bs.modal", () => {
                    window.location = 'worker_dashboard.do';
                })

                let myInterval;

                // ************** Save Chat ***********************
     

                
                const btn_chats = document.querySelectorAll(".btn_chat");

                btn_chats.forEach((btn_chat) => {
                    btn_chat.addEventListener('click', (e) => {
                        let dealId = e.target.value;
                        let roleId = document.querySelector("#role_id_" + dealId);
                        const showChat = document.querySelector("#show_chat" + dealId);
                        let message = document.querySelector("#message_" + dealId);
                        let formChat = document.querySelector("#form_chat_" + dealId)
                        let req = new XMLHttpRequest();
                        let params = "deal_id=" + dealId + "&role_id=" + roleId.value + "&message=" + message.value;
                        req.open("POST", "save_chat.do", "true");
                        req.setRequestHeader("content-type", "application/x-www-form-urlencoded");

                        req.addEventListener('readystatechange', (es) => {
                            if (req.readyState == 4 && req.status == 200) {
                                formChat.reset();
                                showChat.innerHTML = '' + "<div class='col'>";
                                let arr = JSON.parse(req.responseText);
                                for (let obj of arr) {
                                    if (obj.fromTo == true) {
                                        if (obj.message.length > 43) {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class='bg-success rounded ps-1 bg-opacity-25'>" + obj.message + "</p></div></div>";
                                        } else {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class=''> <small class='bg-success rounded px-2 bg-opacity-25'>" + obj.message + "</small></p></div></div>";
                                        }
                                    } else {
                                        if (obj.message.length > 43) {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class='bg-light rounded ps-1'>" + obj.message + "</p></div></div>";
                                        } else {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class=''><small class='bg-light rounded px-2'>" + obj.message + "</small></p></div></div>";
                                        }
                                    }
                                }
                                showChat.innerHTML = showChat.innerHTML + "</div>";
                                showChat.scrollTop = showChat.scrollHeight;
                            }
                        })
                        req.send(params);

                    })
                })

                // ************ show chat ******************

                const chatBtns = document.querySelectorAll(".chat_btn");
                chatBtns.forEach((chatBtn) => {
                    chatBtn.addEventListener('click', (e) => {
                        clearInterval(myInterval);
                        let dealId = e.target.value;
                        const showChat = document.querySelector("#show_chat" + dealId);
                        let flag = true;
                        myInterval = setInterval((i) => {
                            let req = new XMLHttpRequest();
                            let params = "deal_id=" + dealId;
                            req.open('POST', 'show_chat.do', true);
                            req.setRequestHeader("content-type", "application/x-www-form-urlencoded");
                            req.addEventListener('readystatechange', (es) => {
                                if (req.readyState == 4 && req.status == 200) {
                                    showChat.innerHTML = '' + "<div class='col'>";
                                    let arr = JSON.parse(req.responseText);
                                    for (let obj of arr) {
                                        if (obj.fromTo == true) {
                                            if (obj.message.length > 43) {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class='bg-success rounded ps-1 bg-opacity-25'>" + obj.message + "</p></div></div>";
                                            } else {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class=''> <small class='bg-success rounded px-2 bg-opacity-25'>" + obj.message + "</small></p></div></div>";
                                            }
                                        } else {
                                            if (obj.message.length > 43) {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class='bg-light rounded ps-1'>" + obj.message + "</p></div></div>";
                                            } else {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class=''><small class='bg-light rounded px-2'>" + obj.message + "</small></p></div></div>";
                                            }
                                        }
                                    }
                                    showChat.innerHTML = showChat.innerHTML + "</div>";
                                    if (flag)
                                        showChat.scrollTop = showChat.scrollHeight;
                                    flag = false;
                                }
                            })
                            req.send(params);
                        }, 500)
                    })
                })
            </script>
            
            <!-- 
            <script>
                window.addEventListener('scroll',(e) => {
                    const scrollable = document.documentElement.scrollHeight - window.innerHeight;
                    const scrolled = window.scrollY;
                    if(Math.ceil(scrolled) === scrollable) {
                        console.log("hello");
                    }   
                })
            </script>
            -->
        </body>

        </html>