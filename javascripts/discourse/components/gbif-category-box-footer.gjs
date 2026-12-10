import Component from "@glimmer/component";

// Foot of each category card: a muted topic count and a green "Browse" link,
// like "Read more" on the Data Blog cards.
export default class GbifCategoryBoxFooter extends Component {
  get category() {
    return this.args.outletArgs?.category;
  }

  get countLabel() {
    const n = this.category?.topic_count ?? 0;
    return `${n} ${n === 1 ? "topic" : "topics"}`;
  }

  <template>
    {{#if this.category}}
      <div class="gbif-box-foot">
        <span class="gbif-box-foot__count">{{this.countLabel}}</span>
        <a class="gbif-box-foot__more" href={{this.category.url}}>Browse</a>
      </div>
    {{/if}}
  </template>
}
