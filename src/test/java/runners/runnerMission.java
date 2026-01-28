package runners;

import com.intuit.karate.junit5.Karate;

public class runnerMission {

    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:features/mission_Stage1").relativeTo(getClass());
    }
}
