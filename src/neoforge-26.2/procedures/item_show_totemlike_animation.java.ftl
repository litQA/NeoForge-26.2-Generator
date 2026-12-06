<#include "mcitems.ftl">
if(world.isClientSide() && net.minecraft.client.Minecraft.getInstance().player != null)
	net.minecraft.client.Minecraft.getInstance().gameRenderer.displayItemActivation(${mappedMCItemToItemStackCode(input$item, 1)});