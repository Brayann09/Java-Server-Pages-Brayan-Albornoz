package test;

/**
 *
 * @author Brayan Akbornoz
 */
public class NameHandler {
    private String name;
    private String birthDate;

    public NameHandler() {
        name = null;
        birthDate = null;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getBirthDate() {
        return birthDate;
    }

    public void setBirthDate(String birthDate) {
        this.birthDate = birthDate;
    }
}