package com.bdd.steps.http;

import com.bdd.page.http.PageAPI;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.Serenity;

import static org.hamcrest.Matchers.equalTo;

public class StepsAPI {
    private PageAPI pageAPI = new PageAPI();
    private String bodyPreparado;


    @Given("que preparo el json")
    public void prepararJson(String body) {
        this.bodyPreparado = body;
    }

    @When("envio la peticion {string} al endpoint {string}")
    public void envioPeticion(String metodo, String endpoint) {
        pageAPI.ejecutarPeticion(metodo, endpoint, bodyPreparado);
    }

    @Then("la respuesta debe tener codigo {int}")
    public void validarCodigo(int statusCode) {
        pageAPI.getResponse().then().statusCode(statusCode);

    }

    @And("imprimo el valor de la respuesta del api")
    public void imprimoValorApi(){
        System.out.println("Respuesta del API: ");
        Serenity.recordReportData()
                .withTitle("Respuesta del API")
                .andContents(pageAPI.getResponse().prettyPrint());
    }
    @Then("el cuerpo debe contener el {string} {string}")
    public void validarBody(String campo, String respuesta) {
        pageAPI.getResponse().then().body(campo, equalTo(respuesta));
    }

}



