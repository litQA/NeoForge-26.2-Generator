{
  <#if data.hasGenerationConditions()> <#-- The generated feature applies the generation conditions, so the configured feature is nested inside its config -->
  "type": "${modid}:${registryname}",
  "config": {
    "feature": {
      "type": "${generator.map(featuretype, "features")?replace("@modid",modid)}",
      "config": {
        ${configurationcode}
      }
    }
  }
  <#else>
  "type": "${generator.map(featuretype, "features")?replace("@modid",modid)}",
  "config": {
    ${configurationcode}
  }
  </#if>
}
