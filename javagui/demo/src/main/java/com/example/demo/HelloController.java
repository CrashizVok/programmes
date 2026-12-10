package com.example.demo;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.control.Alert;
import javafx.scene.control.Label;
import javafx.scene.control.ListView;
import javafx.stage.FileChooser;

import java.io.File;
import java.io.IOException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.ResourceBundle;
import java.util.Scanner;

public class HelloController implements Initializable {
    static ArrayList<Programmes> data = new ArrayList<>();


    @FXML
    private ListView jobblista;
    @FXML
    private ListView ballista;

    @FXML
    protected void open(ActionEvent actionEvent){
        FileChooser chooser = new FileChooser();
        chooser.setTitle("File");
        chooser.getExtensionFilters().add(
                new FileChooser.ExtensionFilter(
                        "CSV fájlok", "*.csv"
                )
        );

        File selectedFile = chooser.showOpenDialog(HelloApplication.scene.getWindow());
        if (selectedFile != null) {
            try (Scanner scanner = new Scanner(
                    selectedFile,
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

    @FXML
    protected void exit(ActionEvent actionEvent){
        System.exit(1);
    }

    @FXML
    protected void nevjegy(ActionEvent actionEvent){
        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setTitle("Névjegy");
        alert.setHeaderText(null);
        alert.setContentText("made by ?)");
        alert.showAndWait();
    }

    public void partok(){

    }

    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {

    }
}