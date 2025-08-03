import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("Chandragiri") {
            dimension = "flavor-type"
            applicationId = "com.chandragiri.FlutterDev"
            signingConfig = signingConfigs.getByName("iCloud")
            resValue(type = "string", name = "app_name", value = "Chandragiri Smart mBank")
        }
        create("PokharaRoyal") {
            dimension = "flavor-type"
            applicationId = "com.pokharaRoyal.FlutterDev"
            signingConfig = signingConfigs.getByName("microBanking")
            resValue(type = "string", name = "app_name", value = "Pokhara Royal mBank")
        }
    }
}