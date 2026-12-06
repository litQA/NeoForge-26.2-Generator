private static ItemStack itemFromBlockInventory(LevelAccessor world, BlockPos pos, int slot) {
	if (world instanceof ILevelExtension ext) {
		ResourceHandler<ItemResource> itemHandler = ext.getCapability(net.neoforged.neoforge.capabilities.Capabilities.Item.BLOCK, pos, null);
		if (itemHandler != null)
			return ItemUtil.getStack(itemHandler, slot);
	}
	return ItemStack.EMPTY;
}