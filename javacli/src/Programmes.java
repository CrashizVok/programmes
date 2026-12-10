import java.time.LocalDate;

public class Programmes {
    private int party_id;
    private String party_name;
    private int programme_id;
    private String programme_title;
    private String programme_year;
    private int promise_id;
    private String promise_title;
    private String promise_description;
    private String category;


    public int getParty_id() {
        return party_id;
    }

    public void setParty_id(int party_id) {
        this.party_id = party_id;
    }

    public int getProgramme_id() {
        return programme_id;
    }

    public void setProgramme_id(int programme_id) {
        this.programme_id = programme_id;
    }

    public String getParty_name() {
        return party_name;
    }

    public void setParty_name(String party_name) {
        this.party_name = party_name;
    }

    public String getProgramme_year() {
        return programme_year;
    }

    public void setProgramme_year(String programme_year) {
        this.programme_year = programme_year;
    }

    public String getProgramme_title() {
        return programme_title;
    }

    public void setProgramme_title(String programme_title) {
        this.programme_title = programme_title;
    }

    public int getPromise_id() {
        return promise_id;
    }

    public void setPromise_id(int promise_id) {
        this.promise_id = promise_id;
    }

    public String getPromise_title() {
        return promise_title;
    }

    public void setPromise_title(String promise_title) {
        this.promise_title = promise_title;
    }

    public String getPromise_description() {
        return promise_description;
    }

    public void setPromise_description(String promise_description) {
        this.promise_description = promise_description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }
}
