package
{
	// A row of the Settings category list once MenuHelper orders it. Vanilla marks rows by their vanilla position
	// (SetAudioAvailable writes entryList[3]), so writes to disabled and waitingForLoad go to the vanilla row that
	// owns this position.
	public dynamic class MenuHelperCategoryEntry
	{
		public var text:String;
		public var vanillaIndex:int;
		public var menuHelperCategory:*;
		public var slotOwner:MenuHelperCategoryEntry;
		private var isDisabled:Boolean;
		private var isWaiting:Boolean;

		public function MenuHelperCategoryEntry(text:String, vanillaIndex:int, menuHelperCategory:*, disabled:Boolean, waitingForLoad:Boolean)
		{
			this.text = text;
			this.vanillaIndex = vanillaIndex;
			this.menuHelperCategory = menuHelperCategory;
			this.isDisabled = disabled;
			this.isWaiting = waitingForLoad;
		}

		public function get disabled():Boolean
		{
			return this.isDisabled;
		}

		public function set disabled(value:Boolean):void
		{
			if (this.slotOwner != null && this.slotOwner != this)
			{
				this.slotOwner.disabled = value;
				return;
			}
			this.isDisabled = value;
		}

		public function get waitingForLoad():Boolean
		{
			return this.isWaiting;
		}

		public function set waitingForLoad(value:Boolean):void
		{
			if (this.slotOwner != null && this.slotOwner != this)
			{
				this.slotOwner.waitingForLoad = value;
				return;
			}
			this.isWaiting = value;
		}
	}
}
