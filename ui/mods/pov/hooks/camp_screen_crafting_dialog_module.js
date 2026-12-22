(function () {
	function installCraftingSearch() {
		var prototype = CampScreenCraftingDialogModule.prototype;
		var loadFromData = prototype.loadFromData;
		var hide = prototype.hide;
		var destroyDIV = prototype.destroyDIV;

		function cancelSearch(dialog) {
			clearTimeout(dialog.mPovRecipeSearchTimer);
		}

		function createSearch(dialog) {
			var row = $('<div class="pov-crafting-search-row"/>');
			var frame = $('<div class="ui-control pov-crafting-search-input"/>');
			row.append(frame);
			dialog.mFilterPanel.after(row);
			row.parent().addClass('pov-crafting-with-search');

			var input = frame.createInput('', 0, 80, 1, null, 'text-font-medium font-color-description');
			input.attr({ placeholder: 'Search recipes', 'aria-label': 'Search recipes', autocomplete: 'off' });
			input.off('keydown.input').on('keydown.povRecipeSearch', function (_event) {
				var key = _event.which || _event.keyCode;
				if (key === 27 && input.val() === '') {
					input.blur();
					return;
				}
				if (key !== 9) {
					_event.stopPropagation();
				}
				if (key === 27) {
					_event.preventDefault();
					input.val('').trigger('input');
				}
			});

			input.on('input.povRecipeSearch', function () {
				var query = input.val().replace(/^[ \t\r\n]+|[ \t\r\n]+$/g, '').toLowerCase();
				if (query === dialog.mPovRecipeSearch) {
					return;
				}

				dialog.mPovRecipeSearch = query;
				dialog.mListScrollContainer.empty();
				dialog.mSearch.ResultPageList.empty();
				dialog.selectListEntry(null, false);
				dialog.mNoCraftablesLabel.addClass('display-none');

				cancelSearch(dialog);
				dialog.mPovRecipeSearchTimer = setTimeout(function () {
					if (dialog.mPovRecipeSearchInput && dialog.isConnected()) {
						SQ.call(dialog.mSQHandle, 'onPovRecipeSearch', { Query: query }, null);
					}
				}, 160);
			});
			dialog.mPovRecipeSearchInput = input;
			dialog.mPovRecipeSearchDefaultHint = dialog.mNoCraftablesLabel.text();
		}

		prototype.loadFromData = function (_data) {
			if (_data && 'PovRecipeSearch' in _data) {
				if (_data.Title === 'Crafting') {
					if (!this.mPovRecipeSearchInput) {
						createSearch(this);
					}
					cancelSearch(this);
					this.mPovRecipeSearchInput.val('');
					this.mPovRecipeSearch = '';
				} else if (!this.mPovRecipeSearchInput || _data.PovRecipeSearch !== this.mPovRecipeSearch) {
					return;
				}

				var searchEmpty = _data.PovRecipeSearch !== '' && _data.Blueprints.length === 0;
				this.mNoCraftablesLabel.text(searchEmpty ? 'No matching recipes.' : this.mPovRecipeSearchDefaultHint);
				if (_data.Blueprints.length === 0) {
					this.mSearch.ResultPageList.empty();
				}
				loadFromData.apply(this, arguments);

				var hasSelection = this.mSelectedEntry !== null;
				this.mDetailsPanel.CraftButton.enableButton(hasSelection);
				this.mDetailsPanel.CraftForeverButton.enableButton(hasSelection);
				if (searchEmpty) {
					this.mDetailsPanel.Components.empty();
					this.mDetailsPanel.Container.removeClass('display-none').addClass('display-block');
				}
				return;
			}
			return loadFromData.apply(this, arguments);
		};

		prototype.hide = function () {
			cancelSearch(this);
			if (this.mPovRecipeSearchInput) {
				this.mPovRecipeSearchInput.blur();
			}
			return hide.apply(this, arguments);
		};

		prototype.destroyDIV = function () {
			cancelSearch(this);
			this.mPovRecipeSearchInput = null;
			return destroyDIV.apply(this, arguments);
		};
	}

	function installWhenReady(event) {
		if (typeof CampScreenCraftingDialogModule === 'undefined' || event && event.target.tagName !== 'SCRIPT') {
			return;
		}
		document.removeEventListener('load', installWhenReady, true);
		installCraftingSearch();
	}

	// Legends registers the camp dialog as a late script, which can finish loading after this hook.
	document.addEventListener('load', installWhenReady, true);
	installWhenReady();
}());
