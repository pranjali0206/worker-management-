<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="t" uri="http://app.org/example/mytlds" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>#Customer Dashboard</title>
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
                                <li class="breadcrumb-item">Customer(Dashboard)</li>
                            </ol>
                        </nav>
                    </div>
                </div>

                <div class="row mb-5 px-5">
                    <div class="col">
                        <ul class="nav nav-tabs">
                            <li class="nav-item"><button data-bs-toggle="tab" data-bs-target="#work_pane"
                                    class="nav-link active">Works</button></li>
                            <li class="nav-item"><button data-bs-toggle="tab" data-bs-target="#chat_pane"
                                    class="nav-link">Chat</button></li>
                            <li class="nav-item"><button data-bs-toggle="tab" data-bs-target="#deal_pane"
                                    class="nav-link">Deal</button></li>
                        </ul>
                        <div class="tab-content">
                            <div class="tab-pane fade show active " id="work_pane">
                                <div class="row mt-3 justify-content-end">
                                    <div class="col-md-2 me-3 mb-3">
                                        <select name="sort by city" id="sort_city_select">
                                            <option value="">Sort By City</option>
                                            <c:forEach var="city" items="${cities}">
                                                <option value="${city.cityId}" class="sort_city">
                                                    ${city.name}(${city.state.name})</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="col-md-1 ms-3">
                                        <select name="" id="sort_skill_select">
                                            <option value="">Sort By Skill</option>
                                            <c:forEach var="skill" items="${skills}">
                                                <option value="${skill.skillId}">
                                                    ${skill.name}
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="row mt-3" id="work_sort">
                                    <c:forEach var="work" items="${works}">
                                        <div class="col-md-3 mb-3">
                                            <div class="card work_card" style="width: 18rem;" id="${work.workId}">
                                                <c:choose>
                                                    <c:when test="${empty work.logo}">
                                                        <img src="static/media/image/skill/${work.skill.skillId}.jpg"
                                                            class="card-img-top" height="280rem" alt="...">
                                                    </c:when>
                                                    <c:otherwise>
                                                        <img src="show_image.do?path=${work.imagePath}/logo/${work.logo}"
                                                            class="card-img-top" height="280rem" alt="" srcset="">
                                                    </c:otherwise>
                                                </c:choose>
                                                <div class="card-body">
                                                    <h4 class="card-title fw-bold">
                                                        <t:print value="${work.title}" num="22"></t:print>
                                                    </h4>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>

                            <div class="tab-pane fade bg-secondary p-2 text-dark bg-opacity-25 border border-3 border-secondary rounded"
                                id="chat_pane" style="height: 70vh;">
                                <div class="d-flex align-items-start">
                                    <div class="nav flex-column nav-pills me-3" id="v-pills-tab" role="tablist"
                                        aria-orientation="vertical">
                                        <c:forEach var="deal" items="${deals}">
                                            <button
                                                class="nav-link border border-secondary border-3 rounded-3 mt-1 chat_btn fw-bolder"
                                                id="v-pills-${deal.dealId}-tab" data-bs-toggle="pill"
                                                data-bs-target="#v-pills-${deal.dealId}" type="button" role="tab"
                                                aria-controls="v-pills-${deal.dealId}" aria-selected="true"
                                                value="${deal.dealId}">
                                                <t:print value="${deal.title}" num="30"></t:print>
                                            </button>
                                        </c:forEach>
                                    </div>
                                    <div class="tab-content w-100" style="height: 65vh;" id="v-pills-tabContent">
                                        <c:forEach var="deal" items="${deals}">
                                            <div class="tab-pane fade" id="v-pills-${deal.dealId}" role="tabpanel"
                                                aria-labelledby="v-pills-${deal.dealId}-tab" tabindex="0">
                                                <div class="col ms-4 me-4">
                                                    <div class="row bg-secondary bg-gradient">
                                                        <h3>${deal.title}</h3>
                                                        <h5>${deal.work.user.name}</h5>
                                                    </div>
                                                    <div class="row bg-primary p-2 text-dark bg-opacity-10 fw-semibold bg-gradient  overflow-scroll"
                                                        style="height: 46vh;" id="show_chat${deal.dealId}">
                                                    </div>
                                                    <div class="row bg-success p-2 text-dark bg-opacity-25">
                                                        <form action="#" method="post" id="form_chat_${deal.dealId}">
                                                            <div class="input-group mb-3 input-group-lg">
                                                                <input type="hidden" name="deal_id"
                                                                    id="deal_id_${deal.dealId}" value="${deal.dealId}">
                                                                <input type="hidden" name="role_id"
                                                                    id="role_id_${deal.dealId}" value="2">
                                                                <input type="text" class="form-control"
                                                                    id="message_${deal.dealId}"
                                                                    placeholder="Type Message"
                                                                    aria-label="Recipient's username"
                                                                    aria-describedby="basic-addon2">
                                                                <!-- <input type="submit" class="btn btn-outline-secondary"
                                                                value="Send"> -->
                                                                <button class="btn btn-outline-secondary btn_chat"
                                                                    type="button" id="button_chat"
                                                                    value="${deal.dealId}">Send
                                                                </button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                            <div class="tab-pane fade" id="deal_pane">
                                <div class="row mt-3">
                                    <c:forEach var="deal" items="${deals}">
                                        <div class="col-md-3 mb-3">
                                            <div class="card" style="width: 18rem;" id="${deal.dealId}">
                                                <c:choose>
                                                    <c:when test="${empty deal.work.logo}">
                                                        <img src="static/media/image/skill/${deal.work.skill.skillId}.jpg"
                                                            class="card-img-top" height="280rem" alt="...">
                                                    </c:when>
                                                    <c:otherwise>
                                                        <img src="show_image.do?path=${deal.work.imagePath}/logo/${deal.work.logo}"
                                                            class="card-img-top" height="280rem" alt="" srcset="">
                                                    </c:otherwise>
                                                </c:choose>
                                                <div class="card-body">
                                                    <h3 class="card-title fw-bold">
                                                        <t:print value="${deal.title}" num="19"></t:print>
                                                    </h3>
                                                    <h5 class="mt-2"><span class="fw-semibold">Worker Name :-
                                                            <span>
                                                                <t:print value="${deal.work.user.name}" num="12">
                                                                </t:print>
                                                            </span></h5>
                                                    <a href="show_deal_customer.do?deal_id=${deal.dealId}"
                                                        class="btn btn-primary">Show Deal</a>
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

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

            <script>
                let cards = document.querySelectorAll(".work_card")

                cardCall();

                function cardCall() {
                    cards.forEach((card) => {
                        card.addEventListener('click', (e) => {
                            window.location = 'show_work_on_customer.do?work_id=' + e.target.parentNode.id;
                        });
                    });
                }


                let myInterval;

                // *************  save chat *********************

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
                                        if (obj.message.length > 39) {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class='bg-light rounded ps-1'>" + obj.message + "</p></div></div>";
                                        } else {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class=''><small class='bg-light rounded px-2'>" + obj.message + "</small></p></div></div>";
                                        }
                                    } else {
                                        if (obj.message.length > 39) {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class='bg-success rounded ps-1 bg-opacity-25'>" + obj.message + "</p></div></div>";
                                        } else {
                                            showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class=''><small class='bg-success rounded px-2 bg-opacity-25'>" + obj.message + "</small></p></div></div>";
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
                                            if (obj.message.length > 39) {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class='bg-light rounded ps-1'>" + obj.message + "</p></div></div>";
                                            } else {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row'><div class='col-4'><p class=''><small class='bg-light rounded px-1'>" + obj.message + "</small></p></div></div>";
                                            }
                                        } else {
                                            if (obj.message.length > 39) {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class='bg-success rounded ps-1 bg-opacity-25'>" + obj.message + "</p></div></div>";
                                            } else {
                                                showChat.innerHTML = showChat.innerHTML + "<div class='row d-flex'><div class='col-4 ms-auto'><p class=''><small class='bg-success rounded px-1 bg-opacity-25'>" + obj.message + "</small></p></div></div>";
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
                        }, 1000)
                    })
                })

                // ************** sort work ****************
                const work_sort = document.querySelector('#work_sort');
                let flagCity = true;
                let flagSkill = true;
                let skill_id;
                let city_id;

                // ************** sort work by city*********************************

                function sortCity() {
                    flagCity = false;
                    let req = new XMLHttpRequest();
                    let params = 'city_id=' + city_id;
                    req.open('POST', 'work_sort_city.do', true);
                    req.setRequestHeader('content-type', 'application/x-www-form-urlencoded');
                    req.addEventListener("readystatechange", (es) => {
                        if (req.readyState == 4 && req.status == 200) {
                            work_sort.innerHTML = '';
                            let arr = JSON.parse(req.responseText);
                            for (let obj of arr) {
                                let logo1 = obj.logo;
                                let imgPath;
                                if (logo1 == null) {
                                    imgPath = "static/media/image/skill/" + obj.skill.skillId + ".jpg";
                                } else {
                                    imgPath = "show_image.do?path=" + obj.imagePath + "/logo/" + obj.logo;
                                }
                                let title = obj.title;
                                if (title.length > 22) {
                                    title = title.substr(0, 18);
                                    title = title + "...";
                                }
                                work_sort.innerHTML = work_sort.innerHTML + "<div class='col-md-3 mb-3'><div class='card work_card' style='width: 18rem;' id=" + obj.workId + "><img src=" + imgPath + " class='card-img-top' height='280rem' ><div class='card-body'><h4 class='card-title fw-bold'>" + title + "</h4></div></div></div>";
                            }
                            cards = document.querySelectorAll(".work_card");
                            cardCall();
                        }
                    })
                    req.send(params);
                }

                const sort_city_select = document.querySelector("#sort_city_select");
                sort_city_select.addEventListener('change', (e) => {
                    city_id = e.target.value;
                    if (flagSkill) {
                        sortCity();
                    } else {
                        sortCitySkill();
                    }
                });

                // ************** Sort work By Skill ******************
                const sort_skill_select = document.querySelector("#sort_skill_select");
                function sortSkill() {
                    flagSkill = false;
                    let req = new XMLHttpRequest();
                    let params = "skill_id=" + skill_id;
                    req.open('POST', 'work_sort_skill.do', true);
                    req.setRequestHeader('content-type', 'application/x-www-form-urlencoded');
                    req.addEventListener('readystatechange', (es) => {
                        if (req.readyState == 4 && req.status == 200) {
                            work_sort.innerHTML = '';
                            let arr = JSON.parse(req.responseText);
                            for (let obj of arr) {
                                let logo1 = obj.logo;
                                let imgPath;
                                if (logo1 == null) {
                                    imgPath = "static/media/image/skill/" + obj.skill.skillId + ".jpg";
                                } else {
                                    imgPath = "show_image.do?path=" + obj.imagePath + "/logo/" + obj.logo;
                                }
                                let title = obj.title;
                                if (title.length > 22) {
                                    title = title.substr(0, 18);
                                    title = title + "...";
                                }
                                work_sort.innerHTML = work_sort.innerHTML + "<div class='col-md-3 mb-3'><div class='card work_card' style='width: 18rem;' id=" + obj.workId + "><img src=" + imgPath + " class='card-img-top' height='280rem' ><div class='card-body'><h4 class='card-title fw-bold'>" + title + "</h4></div></div></div>";
                            }
                            cards = document.querySelectorAll(".work_card");
                            cardCall();
                        }
                    })
                    req.send(params);
                }
                sort_skill_select.addEventListener('change', (e) => {
                    skill_id = e.target.value;
                    if (flagCity) {
                        sortSkill();
                    } else {
                        sortCitySkill();
                    }
                })

                function sortCitySkill() {
                    flagSkill = false;
                    flagCity = false;
                    let req = new XMLHttpRequest();
                    let params = 'skill_id=' + skill_id + "&city_id=" + city_id;
                    req.open('GET', 'work_sort_city.do?' + params, true);
                    req.setRequestHeader('content-type', 'application/x-www-form-urlencoded');
                    req.addEventListener('readystatechange', (es) => {
                        if (req.status == 200 && req.readyState == 4) {
                            work_sort.innerHTML = '';
                            let arr = JSON.parse(req.responseText);
                            for (let obj of arr) {
                                let logo1 = obj.logo;
                                let imgPath;
                                if (logo1 == null) {
                                    imgPath = "static/media/image/skill/" + obj.skill.skillId + ".jpg";
                                } else {
                                    imgPath = "show_image.do?path=" + obj.imagePath + "/logo/" + obj.logo;
                                }
                                let title = obj.title;
                                if (title.length > 22) {
                                    title = title.substr(0, 18);
                                    title = title + "...";
                                }
                                work_sort.innerHTML = work_sort.innerHTML + "<div class='col-md-3 mb-3'><div class='card work_card' style='width: 18rem;' id=" + obj.workId + "><img src=" + imgPath + " class='card-img-top' height='280rem' ><div class='card-body'><h4 class='card-title fw-bold'>" + title + "</h4></div></div></div>";
                            }
                            cards = document.querySelectorAll(".work_card");
                            cardCall();
                        }
                    })
                    req.send();
                }
            </script>
        </body>

        </html>