package com.ailearning.progressservice.karate;

import com.intuit.karate.junit5.Karate;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.test.context.ActiveProfiles;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@ActiveProfiles("test")
class KarateRunnerTest {

    @LocalServerPort
    private int port;

    @Karate.Test
    Karate testAll() {
        System.setProperty("karate.baseUrl", "http://localhost:" + port);
        return Karate.run("classpath:features").relativeTo(getClass());
    }
}
