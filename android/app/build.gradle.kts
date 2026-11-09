import java.awt.Color
import java.awt.Font
import java.awt.RenderingHints
import java.awt.image.BufferedImage
import java.io.File
import java.util.Base64
import java.util.Properties
import javax.imageio.ImageIO
import org.gradle.api.DefaultTask
import org.gradle.api.file.DirectoryProperty
import org.gradle.api.provider.Property
import org.gradle.api.tasks.Input
import org.gradle.api.tasks.OutputDirectory
import org.gradle.api.tasks.TaskAction
import org.gradle.work.DisableCachingByDefault

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
}

enum class SplashEnvironment {
    DEV,
    PROD
}

@DisableCachingByDefault(because = "Renders with the host system font")
abstract class GenerateSplashLabel : DefaultTask() {
    @get:Input
    abstract val versionName: Property<String>

    @get:Input
    abstract val appEnvironment: Property<SplashEnvironment>

    @get:OutputDirectory
    abstract val outputDirectory: DirectoryProperty

    @TaskAction
    fun generate() {
        val version = versionName.get()
        val label = when (appEnvironment.get()) {
            SplashEnvironment.DEV -> "$version · DEV"
            SplashEnvironment.PROD -> version
        }
        val directory = outputDirectory.get().asFile

        // Match AppColors.mutedLight / mutedDark in app_tokens.dart.
        render(label, Color(0x647580), File(directory, "drawable-xxxhdpi"))
        render(label, Color(0xA2B1BD), File(directory, "drawable-night-xxxhdpi"))
    }

    private fun render(label: String, color: Color, directory: File) {
        // Android 12 branding is 200 x 80 dp; xxxhdpi provides 4x pixels.
        val image = BufferedImage(800, 320, BufferedImage.TYPE_INT_ARGB)
        val graphics = image.createGraphics()
        try {
            graphics.setRenderingHint(
                RenderingHints.KEY_TEXT_ANTIALIASING,
                RenderingHints.VALUE_TEXT_ANTIALIAS_ON
            )
            graphics.color = color
            graphics.font = Font(Font.SANS_SERIF, Font.PLAIN, 48)
            val width = graphics.fontMetrics.stringWidth(label).coerceAtLeast(1)
            graphics.font = graphics.font.deriveFont(48f * minOf(1f, 736f / width))
            val metrics = graphics.fontMetrics
            val x = (image.width - metrics.stringWidth(label)) / 2
            val y = (image.height - metrics.height) / 2 + metrics.ascent
            graphics.drawString(label, x, y)
        } finally {
            graphics.dispose()
        }

        check(directory.isDirectory || directory.mkdirs()) {
            "Could not create native splash resource directory"
        }
        check(ImageIO.write(image, "png", File(directory, "senfy_splash_label.png"))) {
            "Could not write native splash label"
        }
    }
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

android {
    namespace = "com.company.senfy"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.company.senfy"
        missingDimensionStrategy("apis", "defaults")
        missingDimensionStrategy("billingclient", "bc8")
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    val environmentDimension = "environment"
    flavorDimensions += environmentDimension

    productFlavors {
        create("dev") {
            dimension = environmentDimension
        }
        create("prod") {
            dimension = environmentDimension
        }
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties.getProperty("keyAlias")
            keyPassword = keystoreProperties.getProperty("keyPassword")
            storeFile = keystoreProperties.getProperty("storeFile")?.let { file(it) }
            storePassword = keystoreProperties.getProperty("storePassword")
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            proguardFiles("proguard-rules.pro")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

val splashEnvironment = providers.gradleProperty("dart-defines").orElse("").map { value ->
    val code = value.split(',')
        .filter { it.isNotEmpty() }
        .map { String(Base64.getDecoder().decode(it), Charsets.UTF_8) }
        .lastOrNull { it.startsWith("APP_ENVIRONMENT=") }
        ?.substringAfter('=')?.ifEmpty { "prod" } ?: "prod"

    when (code) {
        "dev" -> SplashEnvironment.DEV
        "prod" -> SplashEnvironment.PROD
        else -> error("Invalid APP_ENVIRONMENT for native splash")
    }
}

androidComponents.onVariants { variant ->
    val taskName = "generate${variant.name.replaceFirstChar { it.uppercaseChar() }}SplashLabel"
    val splashLabel = tasks.register<GenerateSplashLabel>(taskName) {
        versionName.set(variant.outputs.first().versionName)
        appEnvironment.set(splashEnvironment)
        outputDirectory.set(layout.buildDirectory.dir("generated/splash/${variant.name}"))
    }
    variant.sources.res?.addGeneratedSourceDirectory(
        splashLabel,
        GenerateSplashLabel::outputDirectory
    )
}
