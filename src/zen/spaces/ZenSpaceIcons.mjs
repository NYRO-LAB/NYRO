/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

class nsZenWorkspaceIcons extends MozXULElement {
  connectedCallback() {
    if (this.delayConnectedCallback() || this.firstElementChild) {
      return;
    }
    this.setAttribute("dont-show", "true");
    this.appendChild(MozXULElement.parseXULToFragment(`
      <toolbarbutton id="nyro-space-switcher" type="menu"
                     context="zenWorkspaceMoreActions">
        <menupopup id="nyro-spaces-popup" position="before_start">
          <menuseparator/>
          <menuitem data-l10n-id="zen-panel-ui-workspaces-create"
                    command="cmd_zenOpenWorkspaceCreation" key="zen-workspace-create"/>
        </menupopup>
      </toolbarbutton>
    `));
    const popup = this.querySelector("#nyro-spaces-popup");
    popup.addEventListener("popupshowing", event => {
      if (event.target !== popup) {
        return;
      }
      const separator = popup.querySelector("menuseparator");
      for (const item of popup.querySelectorAll("[zen-workspace-id]")) {
        item.remove();
      }
      for (const space of gZenWorkspaces.getWorkspaces()) {
        separator.before(gZenWorkspaces.generateMenuItemForWorkspace(space));
      }
    });
    popup.addEventListener("command", event => {
      const id = event.target.getAttribute("zen-workspace-id");
      if (id) {
        gZenWorkspaces.changeWorkspaceWithID(id);
      }
    });
    window.addEventListener("ZenWorkspacesUIUpdate", event => {
      this.activeIndex = event.detail.activeIndex;
    });
  }

  set activeIndex(uuid) {
    const space = gZenWorkspaces.getWorkspaceFromId(uuid);
    const button = this.firstElementChild;
    if (!space || !button || gZenWorkspaces.privateWindowOrDisabled) {
      this.setAttribute("dont-show", "true");
      return;
    }
    this.removeAttribute("dont-show");
    document.l10n.setAttributes(button, "nyro-space-switcher", { name: space.name });
  }

  get activeIndex() {
    return gZenWorkspaces.activeWorkspace;
  }
}

customElements.define("zen-workspace-icons", nsZenWorkspaceIcons);
