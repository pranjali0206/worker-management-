package controllers;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import utils.AppUtil;
import utils.EmailSender;
import utils.EmailTemplates;
import utils.GoogleRecaptcha;
import utils.MessageTemplate;
import utils.PatternMatcher;
import models.City;
import models.Gender;
import models.User;
import models.Role;

import java.io.File;
import java.io.IOException;

import java.sql.Date;
import java.time.LocalDate;

@WebServlet("/signup.do")
public class SignupServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.getRequestDispatcher("signup.jsp").forward(request, response);
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        ServletContext context = getServletContext();

        Integer roleId = Integer.parseInt(request.getParameter("role_id"));
        String nextPage = "signup.do?role_id=" + roleId;

        if (GoogleRecaptcha.googleRecatcher(request)) {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            Integer cityId = Integer.parseInt(request.getParameter("city_id"));
            String contact = request.getParameter("contact");
            Integer genderId = Integer.parseInt(request.getParameter("gender_id"));
            String address = request.getParameter("address");

            String date = request.getParameter("dob");
            Date dob = Date.valueOf(LocalDate.now());
            if (!date.equals("")) {
                dob = Date.valueOf(date);
            }

            boolean flag = true;

            nextPage = nextPage + "&name_value=" + name;
            if (!PatternMatcher.checkPattern(PatternMatcher.NAME_PATTERN, name)) {
                nextPage = nextPage + "&name_err_message=h";
                flag = false;
            }

            nextPage = nextPage + "&email_value=" + email;
            if (!PatternMatcher.checkPattern(PatternMatcher.EMAIL_PATTERN, email)) {
                nextPage = nextPage + "&email_err_message=h";
                flag = false;
            }

            if (!PatternMatcher.checkPattern(PatternMatcher.PASSWORD_PATTERN, password)) {
                nextPage = nextPage + "&password_err_message=h";
                flag = false;
            }

            nextPage = nextPage + "&gender_value=" + genderId;
            if (genderId == 0) {
                nextPage = nextPage + "&gender_err_message=h";
                flag = false;
            }

            nextPage = nextPage + "&dob_value=" + dob;
            if (!PatternMatcher.checkAge(dob)) {
                nextPage = nextPage + "&dob_err_message=h";
                flag = false;
            }

            nextPage = nextPage + "&city_value=" + cityId;
            if (cityId == 0) {
                nextPage = nextPage + "&city_err_message=h";
                flag = false;
            }

            nextPage = nextPage + "&contact_value=" + contact;
            if (!PatternMatcher.checkPattern(PatternMatcher.CONTACT_PATTERN, contact)) {
                nextPage = nextPage + "&contact_err_message=h";
                flag = false;
            }

            nextPage = nextPage + "&address_value=" + address;
            // if (!PatternMatcher.checkPattern(PatternMatcher.ADDRESS_PATTERN, address)) {
            //     nextPage = nextPage + "&address_err_message=1";
            // }

            if (flag) {
                String verificationCode = AppUtil.generateEmailVerificationCode();

                User user = new User(name, email, password, contact, new City(cityId), address, verificationCode,
                        new Gender(genderId), new Role(roleId), dob);

                if (user.saveUser()) {
                    String subject = "Email Verification Mail";
                    String emailContent = EmailTemplates.generateWelcomeMail(name, email, verificationCode, roleId);
                    EmailSender.sendEmail(email, subject, emailContent);
                    String userPath = context.getRealPath("/WEB-INF/uploads/" + Role.types[roleId - 1].toLowerCase());
                    File file = new File(userPath, email + "/logo");
                    file.mkdirs();
                    String signupSuccessMessage = MessageTemplate.getSignupSuccessMessage();
                    nextPage = "message.jsp?color=alert-success&message=" + signupSuccessMessage;
                } else {
                    nextPage = nextPage + "&email_already=" + email;
                }
            }
        }
        response.sendRedirect(nextPage);
    }
}
