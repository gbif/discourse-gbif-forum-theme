import Component from "@glimmer/component";
import { service } from "@ember/service";

// Top-level categories as outlined chips under the welcome-banner search,
// like the topic chips under the Data Blog search.
export default class GbifCategoryChips extends Component {
  @service site;

  get categories() {
    if (!settings.show_category_chips) {
      return [];
    }
    const hidden = (settings.chip_hidden_categories || "")
      .split("|")
      .map((x) => x.trim().toLowerCase())
      .filter(Boolean);
    return (this.site.categories || [])
      .filter(
        (c) =>
          !c.parent_category_id &&
          !c.read_restricted && // staff-only and private categories
          !c.isMuted &&
          !hidden.includes(c.slug?.toLowerCase())
      )
      .sort((a, b) => (a.position ?? 0) - (b.position ?? 0));
  }

  <template>
    {{#if this.categories.length}}
      <nav class="gbif-chips" aria-label="Categories">
        {{#each this.categories as |c|}}
          <a class="gbif-chip" href={{c.url}}>
            {{c.name}}
            {{#if c.topic_count}}
              <span class="gbif-chip__count">{{c.topic_count}}</span>
            {{/if}}
          </a>
        {{/each}}
      </nav>
    {{/if}}
  </template>
}
