package
{
	// A MenuHelper row on a vanilla Settings page. Vanilla's Audio page turns every row into a slider after the game fills it.
	public dynamic class MenuHelperSettingsEntry
	{
		private var fixedMovieType:uint;

		public function MenuHelperSettingsEntry(movieType:uint)
		{
			this.fixedMovieType = movieType;
		}

		public function get movieType():uint
		{
			return this.fixedMovieType;
		}

		public function set movieType(value:uint):void
		{
		}
	}
}
