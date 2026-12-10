import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.util.*;
import java.util.function.Predicate;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    static ArrayList<Programmes> data = new ArrayList<>();

    public static void main(String[] args) {
        read();
        System.out.println("1, feladat");
        System.out.println("Beolvasott sorok száma: " + data.size());

        System.out.println("2, feladat");

        Programmes finalAns = null;
        int lastLength = 0;
        for (Programmes obj : data){
            if (wordLength(obj.getPromise_title()) > lastLength){
                finalAns = obj;
                lastLength = wordLength(obj.getPromise_title());
            }
        }
        assert finalAns != null;
        System.out.println("Leghosszabb ígéret címe: " + finalAns.getPromise_title() + " (" + finalAns.getCategory() + ")");

        System.out.println("3, feladat");
        Set<Programmes> news = new HashSet<>(); // TODO -- SORT and !REPEAT
        for (Programmes obj : data){
            if (!Objects.equals(obj.getProgramme_year(), "")){
                if (Integer.parseInt(obj.getProgramme_year()) > 2022){
                    news.add(obj);
                }
            }
        }

        System.out.println("2022-nél újabb programhoz tartozó pártok: ");
        for (Programmes obj : news){
            System.out.println(obj.getParty_name() + " - " + obj.getProgramme_year());
        }

        System.out.println("4, feladat");
        ArrayList<Programmes> socs = new ArrayList<>();

        for (Programmes obj : data){
            if (Objects.equals(obj.getCategory(), "Szociális")){
                socs.add(obj);
            }
        }

        int random = (int) Math.round(Math.random() * (socs.size()-1) );


        System.out.println("Szociális kategóriájú ígéretek száma: " + socs.size());
        int index = 0;
        for (Programmes obj : socs){
            if (random == index){
                System.out.println("Ígéret: " + obj.getPromise_title());
                System.out.println("Párt: " + obj.getParty_name());
                System.out.println("Program: " + obj.getProgramme_title());
            }
            index++;
        }

        System.out.println("5, feladat");
        Set<String> partyes = new TreeSet<>();
        int sum = 0;
        for (Programmes obj : data){
            if (!Objects.equals(obj.getProgramme_year(), "")){
                if (!partyes.contains(obj.getParty_name())){
                    sum += Integer.parseInt(obj.getProgramme_year());
                }
                partyes.add(obj.getParty_name());
            }
        }

        int distance = 0;
        Programmes prog = null;

        for (Programmes obj : data){
            if (!Objects.equals(obj.getProgramme_year(), "")){
                int newdistance = Math.abs(Integer.parseInt(obj.getProgramme_year()));
                if (newdistance < distance){
                    prog = obj;
                }
                distance = newdistance;
            }
        }
        assert prog != null;
        System.out.println("Programévek átlaga (üres értékek nélkül): " + (float) sum / partyes.size());
        System.out.println("Az átlaghoz legközelebbi program:");
        System.out.println("Párt: " + prog.getParty_name());
        System.out.println("Program: " + prog.getProgramme_title());
        System.out.println("Év: " + prog.getProgramme_year());

        System.out.println("6, feladat");
        System.out.println("Kategóriánkénti darabszám (növekvő sorrend): ");
        Map<String, Integer> categs = new LinkedHashMap<>(); // TODO -- SORT
        for (Programmes obj : data){
            if (!categs.containsKey(obj.getCategory())){
                categs.put(obj.getCategory(), 1);
            }
            else{
                int number = categs.get(obj.getCategory());
                number++;
                categs.put(obj.getCategory(), number);
            }
        }
        //System.out.println(categs);

        for (String key : categs.keySet()){
            System.out.println(key + "  " + categs.get(key));
        }

        System.out.println("7, feladat");
        Set<String> nevek = new TreeSet<>();

        for (Programmes obj : data){
            nevek.add(obj.getParty_name());
        }

        try (PrintWriter writer = new PrintWriter(
                "pnevek.txt ",
                StandardCharsets.UTF_8
        )) {
            for (String item : nevek) {
                writer.println(item);
            }

            System.out.println("Egyedi pártnevek mentve a pnevek.txt fájlba.");
            System.out.println("Mentett nevek száma: " + nevek.size());
            for (String nev : nevek){
                System.out.println(nev);
            }
        }
        catch (Exception e){
            System.out.println(e);
        }


    }

    public static int wordLength(String word){
        return word.split("").length;
    }

    public static void read(){
        try (Scanner scanner = new Scanner(
                new File("C:\\Users\\User\\Documents\\GITHUB\\forras\\forras\\javacli\\programmes.csv"),
                StandardCharsets.UTF_8
        )) {
            if (scanner.hasNextLine()) {
                scanner.nextLine();
            }


            while (scanner.hasNextLine()) {
                Programmes obj = new Programmes();
                String line = scanner.nextLine();
                String[] fields = line.split(",", -1);

                obj.setParty_id(Integer.parseInt(fields[0]));
                obj.setParty_name(fields[1]);
                obj.setProgramme_id(Integer.parseInt(fields[2]));
                obj.setProgramme_title(fields[3]);
                obj.setProgramme_year(fields[4]);
                obj.setPromise_id(Integer.parseInt(fields[5]));
                obj.setPromise_title(fields[6]);
                obj.setPromise_description(fields[7]);
                obj.setCategory(fields[8]);

                data.add(obj);
            }


        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}