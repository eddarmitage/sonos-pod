plugins {
    base
    id("org.siouan.frontend-jdk21") version "10.0.0"
}

frontend {
    nodeVersion.set("22.14.0")
    assembleScript.set("run build")
    checkScript.set("run test")
}

tasks.named("assemble") {
    dependsOn("assembleFrontend")
}

tasks.named("check") {
    dependsOn("checkFrontend")
}
