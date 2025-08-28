package tlds;

import java.io.IOException;

import javax.servlet.jsp.JspContext;
import javax.servlet.jsp.JspException;
// import javax.servlet.jsp.JspWriter;
// import javax.servlet.jsp.tagext.SimpleTagSupport;

public class TagHandler2 extends javax.servlet.jsp.tagext.SimpleTagSupport{
    public String value;
    public Integer num;

    // @Override
    public void doTag() throws IOException, JspException{
        JspContext context = getJspContext();
        javax.servlet.jsp.JspWriter out = context.getOut();
        if(value.length() <= num) {
            out.print(value);
        } else {
            for(int i=0;i<num-4;i++) {
                out.print(value.charAt(i));
            }
            out.print("...");
        }
    }

    public String getValue() {
        return value;
    }
    
    public void setValue(String value) {
        this.value = value;
    }

    public Integer getNum() {
        return num;
    }

    public void setNum(Integer num) {
        this.num = num;
    }
}
