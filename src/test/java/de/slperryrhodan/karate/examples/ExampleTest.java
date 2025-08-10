package de.slperryrhodan.karate.examples;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class ExampleTest {

    @Test
    void taggedScenarios() {
        var result = Karate.run("classpath:de/slperryrhodan/karate/examples/CallingTaggedScenario.feature")
                .relativeTo(this.getClass())
                .tags("~@ignore")
                .outputHtmlReport(true)
                .outputCucumberJson(true)
                .reportDir("build/reports")
                .parallel(1);

        assertEquals(0, result.getFailCount(), result.getErrorMessages());
    }

    @Test
    void taggedExamples() {
        var result = Karate.run("classpath:de/slperryrhodan/karate/examples/CallingTaggedExample.feature")
                .relativeTo(this.getClass())
                .tags("~@ignore")
                .outputHtmlReport(true)
                .outputCucumberJson(true)
                .reportDir("build/reports")
                .parallel(1);

        assertEquals(0, result.getFailCount(), result.getErrorMessages());
    }
}
