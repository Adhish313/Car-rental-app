plugins {
    alias(libs.plugins.android.application) apply false
}

// Redirect root build output to avoid semicolon in path breaking javac classpath on Windows
project.layout.buildDirectory = file("D:/velocity_build/root")
