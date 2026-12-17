import { i18n } from "discourse-i18n";

// Heading above the category list on the Categories page.
const TavernRoomsHeading = <template>
  {{#if settings.show_rooms_heading}}
    <div class="tavern-rooms-heading">
      <h2 class="tavern-rooms-heading__title">
        {{i18n (themePrefix "rooms.title")}}
      </h2>
      <span class="tavern-rooms-heading__subtitle">
        {{i18n (themePrefix "rooms.subtitle")}}
      </span>
    </div>
  {{/if}}
</template>;

export default TavernRoomsHeading;
