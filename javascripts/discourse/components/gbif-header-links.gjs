import Component from "@glimmer/component";

// Links to the rest of the GBIF family on the right of the header.
// Setting format: "Label,URL|Label,URL"
export default class GbifHeaderLinks extends Component {
  get links() {
    return (settings.header_links || "")
      .split("|")
      .map((item) => {
        const i = item.indexOf(",");
        if (i < 1) {
          return null;
        }
        return {
          label: item.slice(0, i).trim(),
          url: item.slice(i + 1).trim(),
        };
      })
      .filter((l) => l && l.label && l.url);
  }

  <template>
    {{#if this.links.length}}
      <nav class="gbif-header-links" aria-label="GBIF sites">
        {{#each this.links as |l|}}
          <a class="gbif-header-links__link" href={{l.url}}>{{l.label}}</a>
        {{/each}}
      </nav>
    {{/if}}
  </template>
}
