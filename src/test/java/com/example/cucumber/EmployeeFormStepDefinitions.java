package com.example.cucumber;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.ObjectMapper;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class EmployeeFormStepDefinitions {

    private static final String BASE_URL = "http://localhost:8080/SpringMvcHelloWorld";

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();

    private String jwtToken;
    private HttpResponse<String> lastResponse;
    private Map<String, Object> lastResponseBody;

    @Before
    public void setUp() {
        // Dummy token since your project has no real JWT login endpoint
        jwtToken = "dummy-token";
    }

    @Given("the employee registration API is available")
    public void theEmployeeRegistrationApiIsAvailable() {
        assertNotNull(jwtToken);
    }

    @When("I fill in the employee form with the following data:")
    public void iFillInTheEmployeeFormWithTheFollowingData(DataTable dataTable)
            throws IOException, InterruptedException {

        Map<String, String> formData = dataTable.asMaps().get(0);

        java.util.HashMap<String, String> payload = new java.util.HashMap<>();
        payload.put("name", formData.getOrDefault("name", ""));
        payload.put("email", formData.getOrDefault("email", ""));
        payload.put("contactNumber", formData.getOrDefault("contactNumber", ""));
        payload.put("position", formData.getOrDefault("position", ""));

        String jsonPayload = objectMapper.writeValueAsString(payload);

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees"))
                .header("Content-Type", "application/json")
                // JWT authorization removed
                // .header("Authorization", "Bearer " + jwtToken)
                .POST(HttpRequest.BodyPublishers.ofString(jsonPayload))
                .build();

        lastResponse = httpClient.send(
                request,
                HttpResponse.BodyHandlers.ofString()
        );

        lastResponseBody = objectMapper.readValue(
                lastResponse.body(),
                objectMapper.getTypeFactory()
                        .constructMapType(Map.class, String.class, Object.class)
        );
    }

    @Then("the employee should be registered successfully")
    public void theEmployeeShouldBeRegisteredSuccessfully() {

        assertEquals(
                200,
                lastResponse.statusCode(),
                "Expected HTTP 200 but got " +
                lastResponse.statusCode() +
                " Body: " + lastResponse.body()
        );

        assertEquals("success", lastResponseBody.get("status"));
    }

    @Then("the registration should fail with validation errors")
    public void theRegistrationShouldFailWithValidationErrors() {

        assertEquals(
                400,
                lastResponse.statusCode(),
                "Expected HTTP 400 but got " +
                lastResponse.statusCode()
        );

        assertEquals("error", lastResponseBody.get("status"));
    }

    @And("the response should contain the employee name {string}")
    public void theResponseShouldContainTheEmployeeName(String expectedName) {

        @SuppressWarnings("unchecked")
        Map<String,Object> employee =
                (Map<String,Object>) lastResponseBody.get("employee");

        assertNotNull(employee);
        assertEquals(expectedName, employee.get("name"));
    }

    @And("the error response should contain a message for field {string}")
    public void theErrorResponseShouldContainAMessageForField(String fieldName) {

        @SuppressWarnings("unchecked")
        Map<String,String> errors =
                (Map<String,String>) lastResponseBody.get("errors");

        assertNotNull(errors);

        assertTrue(
                errors.containsKey(fieldName),
                "Errors missing field: " + fieldName
        );
    }
}