import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { service } from "@ember/service";
import { htmlSafe } from "@ember/template";
import { ajax } from "discourse/lib/ajax";

// Below the categories on the homepage:
// 1. Latest topics, in the same hairline rows as the topic list
// 2. "From the Data Blog": the newest Data Blog discussions as blog-style cards
function formatDate(iso) {
  if (!iso) {
    return "";
  }
  return new Date(iso).toLocaleDateString("en-GB", {
    day: "numeric",
    month: "short",
    year: "numeric",
  });
}

export default class GbifHomeFeed extends Component {
  @service router;
  @service site;

  @tracked latest = [];
  @tracked blog = [];

  constructor() {
    super(...arguments);
    if (this.isHome) {
      this.load();
    }
  }

  // Only on the top-level categories page, not inside a category
  get isHome() {
    return this.router.currentRouteName === "discovery.categories";
  }

  get blogCategory() {
    const slug = (settings.data_blog_category_slug || "").trim();
    if (!slug) {
      return null;
    }
    return (this.site.categories || []).find((c) => c.slug === slug) || null;
  }

  get blogUrl() {
    return settings.data_blog_url;
  }

  categoryFor(id) {
    return (this.site.categories || []).find((c) => c.id === id);
  }

  shape(t) {
    const c = this.categoryFor(t.category_id);
    return {
      id: t.id,
      title: t.fancy_title || t.title,
      url: `/t/${t.slug}/${t.id}`,
      repliesLabel: (() => {
        const n = Math.max((t.posts_count || 1) - 1, 0);
        return `${n} ${n === 1 ? "reply" : "replies"}`;
      })(),
      date: formatDate(t.bumped_at || t.last_posted_at || t.created_at),
      created: formatDate(t.created_at),
      excerpt: t.excerpt,
      category: c
        ? {
            name: c.name,
            url: c.url,
            style: htmlSafe(`--gbif-cat: #${c.color}`),
          }
        : null,
    };
  }

  async load() {
    const notPinned = (t) => !t.pinned && !t.pinned_globally;

    if (settings.show_latest && settings.latest_count > 0) {
      try {
        const data = await ajax("/latest.json");
        this.latest = (data?.topic_list?.topics || [])
          .filter(notPinned)
          .slice(0, settings.latest_count)
          .map((t) => this.shape(t));
      } catch {
        this.latest = [];
      }
    }

    const cat = this.blogCategory;
    if (cat && settings.data_blog_count > 0) {
      try {
        const data = await ajax(`/c/${cat.slug}/${cat.id}/l/latest.json`);
        this.blog = (data?.topic_list?.topics || [])
          .filter((t) => notPinned(t) && t.id !== cat.topic_id)
          .sort((a, b) => new Date(b.created_at) - new Date(a.created_at))
          .slice(0, settings.data_blog_count)
          .map((t) => this.shape(t));
      } catch {
        this.blog = [];
      }
    }
  }

  <template>
    {{#if this.isHome}}
      {{#if this.latest.length}}
        <section class="gbif-feed gbif-latest">
          <header class="gbif-feed__head">
            <h2 class="gbif-feed__title">Latest</h2>
            <a class="gbif-feed__more" href="/latest">All latest topics</a>
          </header>
          <ul class="gbif-latest__list">
            {{#each this.latest as |t|}}
              <li class="gbif-latest__row">
                <div class="gbif-latest__main">
                  <a class="gbif-latest__title" href={{t.url}}>{{htmlSafe
                      t.title
                    }}</a>
                  {{#if t.category}}
                    <a
                      class="gbif-chip gbif-chip--small"
                      href={{t.category.url}}
                      style={{t.category.style}}
                    ><span
                        class="gbif-chip__dot"
                        aria-hidden="true"
                      ></span>{{t.category.name}}</a>
                  {{/if}}
                </div>
                <span class="gbif-latest__meta">
                  {{t.repliesLabel}} · {{t.date}}
                </span>
              </li>
            {{/each}}
          </ul>
        </section>
      {{/if}}

      {{#if this.blog.length}}
        <section class="gbif-feed gbif-blog">
          <header class="gbif-feed__head">
            <h2 class="gbif-feed__title">From the Data Blog</h2>
            {{#if this.blogUrl}}
              <a class="gbif-feed__more" href={{this.blogUrl}}>Visit the Data
                Blog</a>
            {{/if}}
          </header>
          <div class="gbif-blog__grid">
            {{#each this.blog as |t|}}
              <article class="gbif-blog__card">
                <span class="gbif-blog__date">{{t.created}}</span>
                <h3 class="gbif-blog__title"><a href={{t.url}}>{{htmlSafe
                      t.title
                    }}</a></h3>
                <a class="gbif-blog__more" href={{t.url}}>Join the discussion</a>
              </article>
            {{/each}}
          </div>
        </section>
      {{/if}}
    {{/if}}
  </template>
}
