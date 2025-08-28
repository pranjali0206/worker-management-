package listeners;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

import models.City;
import models.Gender;
import models.Skill;
import utils.Database;
import utils.EmailSender;
import utils.EmailTemplates;
import utils.GoogleRecaptcha;

import java.util.ArrayList;

public class AppListenerImp implements ServletContextListener {
    public void contextInitialized(ServletContextEvent ev) {
        ServletContext context = ev.getServletContext();

        EmailSender.fromEmail = context.getInitParameter("from_email");
        EmailSender.password = context.getInitParameter("from_email_password");

        EmailTemplates.hostName = context.getInitParameter("host_name");

        Database.driver = context.getInitParameter("driver");
        Database.driverURL = context.getInitParameter("driver_url");
        Database.driverUser = context.getInitParameter("driver_user");
        Database.driverPassword = context.getInitParameter("driver_password");

        GoogleRecaptcha.secuirtKey = context.getInitParameter("google_secuirtKey");

        System.out.println("~ ################################ ~");
        System.out.println("~ #### Welcome TO wma ########### ~");
        System.out.println("~ ################################ ~");
        System.out.println("~ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ~");
        System.out.println("~ ##### Loading Database ######### ~");
        System.out.println("~ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ~");

        ArrayList<City> cities = City.collectAllCities();
        context.setAttribute("cities", cities);

        ArrayList<Gender> genders = Gender.collectAllGenders();
        context.setAttribute("genders", genders);

        ArrayList<Skill> skills = Skill.collectAllSkills();
        context.setAttribute("skills", skills);
    }

    public void contextDestroyed(ServletContextEvent ev) {

    }
}