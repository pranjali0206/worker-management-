package tlds;

import java.io.IOException;
import java.sql.Date;

import java.time.LocalDate;
import java.time.Period;
import java.time.format.DateTimeFormatter;

import javax.servlet.jsp.tagext.SimpleTagSupport;
import javax.servlet.jsp.JspContext;
import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;

public class TagHandler extends SimpleTagSupport{
    public Date date;

    // @Override
    public void doTag() throws IOException, JspException {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
        LocalDate birthDate = LocalDate.parse(date.toString(), formatter);
        LocalDate today = LocalDate.now();
        int birth =  Period.between(birthDate, today).getYears();
        JspContext context = getJspContext();
        JspWriter out = context.getOut();
        out.print(birth);
    }

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }
}
