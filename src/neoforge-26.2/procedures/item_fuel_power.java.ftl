<#include "mcitems.ftl">
/*@int*/(world instanceof ServerLevel _levelFV${cbi} ? _levelFV${cbi}.fuelValues().burnDuration(${mappedMCItemToItemStackCode(input$item, 1)}) : 0)
