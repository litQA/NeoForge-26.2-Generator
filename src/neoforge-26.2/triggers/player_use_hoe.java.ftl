<#include "procedures.java.ftl">
@EventBusSubscriber public class ${name}Procedure {
	@SubscribeEvent public static void onUseHoe(UseItemOnBlockEvent event) {
		if (event.getUsePhase() == UseItemOnBlockEvent.UsePhase.ITEM_AFTER_BLOCK && event.getPlayer() != null) {
			if (canTill(event)) {
				<#assign dependenciesCode>
					<@procedureDependenciesCode dependencies, {
						"x": "event.getPos().getX()",
						"y": "event.getPos().getY()",
						"z": "event.getPos().getZ()",
						"world": "event.getLevel()",
						"entity": "event.getPlayer()",
						"blockstate": "event.getLevel().getBlockState(event.getPos())",
						"event": "event"
					}/>
				</#assign>
				execute(event<#if dependenciesCode?has_content>,</#if>${dependenciesCode});
			}
		}
	}

	<#-- mirrors HoeItem#useOn, so the trigger only fires when the block will actually be tilled -->
	private static boolean canTill(UseItemOnBlockEvent event) {
		ItemStack itemstack = event.getItemStack();
		if (itemstack.isEmpty() || !itemstack.getItem().canPerformAction(itemstack, ItemAbilities.HOE_TILL))
			return false;
		return event.getLevel().getBlockState(event.getPos())
				.getToolModifiedState(event.getUseOnContext(), ItemAbilities.HOE_TILL, false) != null;
	}
