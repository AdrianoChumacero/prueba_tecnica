package com.reto.runners;

import com.intuit.karate.junit5.Karate;

class RunnerUsuariosTest {

    @Karate.Test
    Karate testUsuarios() {
        return Karate.run("classpath:features/usuarios")
                .tags("@usuarios");
    }
}
