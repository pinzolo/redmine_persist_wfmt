if (window.pwfmt == null) {
  window.pwfmt = {
    toolbarElements: {},
    insertFormatHidden: function(doc, fieldId, format) {
      var hiddenId = 'pwfmt-format-' + fieldId;
      if (doc.getElementById(hiddenId) != null) {
        return;
      }
      var field = doc.getElementById(fieldId);
      var hidden = doc.createElement('input');
      hidden.type = 'hidden';
      hidden.id = hiddenId;
      hidden.className = 'pwfmt-format';
      hidden.name = 'pwfmt[formats][' + fieldId + ']';
      hidden.value = format;
      field.parentNode.appendChild(hidden);
    },
    insertFormatSelector: function(doc, fieldId, format, formats, toolbar, helpLinks) {
      var selectorId = 'pwfmt-select-' + fieldId;
      if (doc.getElementById(selectorId) != null) {
        return;
      }

      var select = doc.createElement('select');
      select.id = selectorId;
      select.className = 'pwfmt-select';
      select.dataset.target = fieldId;
      formats.forEach(function(fmt) {
        var opt = doc.createElement('option');
        opt.value = fmt[1];
        opt.text = fmt[0];
        opt.selected = opt.value === format;
        select.options.add(opt);
      });
      select.addEventListener(
        'change',
        function() {
          var selected = this.options[this.selectedIndex].value;
          pwfmt.switchFormat(toolbar, selected);
          this.focus();
          var hidden = doc.getElementById('pwfmt-format-' + fieldId);
          if (hidden == null) {
            return;
          }
          hidden.value = selected;
        },
        false
      );
      toolbar.formatSelector = select;
      toolbar.pwfmtHelpLinks = helpLinks || {};
      toolbar.pwfmtPreviewUrl = toolbar.previewTab.firstChild.getAttribute('data-url');
      pwfmt.switchFormat(toolbar, select.value);
    },
    storeToolbarElements: function(format) {
      pwfmt.toolbarElements[format] = jsToolBar.prototype.elements;
      jsToolBar.prototype.elements = {};
    },
    restoreToolbarElements: function(format) {
      jsToolBar.prototype.elements = pwfmt.toolbarElements[format];
    },
    switchFormat: function(toolbar, format) {
      if (pwfmt.toolbarElements[format] != null) {
        toolbar.elements = pwfmt.toolbarElements[format];
        // shortcuts are shared by all toolbars and never cleared by jsToolBar.
        toolbar.shortcuts = {};
        toolbar.draw();
      }
      toolbar.toolbar.append(toolbar.formatSelector);
      if (toolbar.pwfmtHelpLinks[format] != null) {
        toolbar.setHelpLink(toolbar.pwfmtHelpLinks[format]);
      }

      var url = toolbar.pwfmtPreviewUrl;
      url += (url.indexOf('?') < 0 ? '?' : '&') + 'pwfmt_format=' + encodeURIComponent(format);
      toolbar.setPreviewUrl(url);
      // jQuery caches data-url once the preview tab is clicked.
      $(toolbar.previewTab.firstChild).data('url', url);
    }
  };
}
