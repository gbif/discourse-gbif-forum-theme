import Component from "@glimmer/component";

export default class GbifIntroLede extends Component {
  get lede() {
    return (settings.intro_lede || "").trim();
  }

  <template>
    {{#if this.lede}}
      <p class="gbif-lede">{{this.lede}}</p>
    {{/if}}
  </template>
}
