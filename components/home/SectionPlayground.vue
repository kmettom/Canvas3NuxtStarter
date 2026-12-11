<template>
  <div class="playground-section">
    <Container additional-class="playground-container">
      <h2 class="heading-2 playground-title">
        <CanvasHeadline text="PLAYGROUND" />
      </h2>

      <p class="playground-summary">
        More examples and experiments, each on its own page.
      </p>

      <NuxtLink class="playground-btn" to="/playground">
        Enter playground
      </NuxtLink>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";
</script>

<style lang="scss" scoped>
.playground-section {
  position: relative;
  padding: 120px 0 140px;
  @include respond-width($w-s) {
    padding: 80px 0 100px;
  }
}

.playground-container {
  padding: 0 20px;
  box-sizing: border-box;
  color: var(--light-color);
}

.playground-title {
  color: var(--light-color);
}

.playground-summary {
  @include body-font;
  max-width: 540px;
  margin-top: 36px;
  font-size: 18px;
  line-height: 150%;
  color: color-mix(in srgb, var(--light-color) 65%, var(--dark-color));
  @include respond-width($w-s) {
    margin-top: 28px;
    font-size: 16px;
  }
}

.playground-btn {
  @include body-font-bold;
  display: inline-block;
  margin-top: 36px;
  padding: 13px 26px;
  font-size: 15px;
  line-height: 1;
  text-decoration: none;
  color: var(--dark-color);
  background-color: var(--light-color);
  border: 1.5px solid var(--light-color);
  border-radius: 999px;
  transition:
    background-color 0.25s ease,
    color 0.25s ease;

  &:hover {
    background-color: transparent;
    color: var(--light-color);
  }

  &:focus-visible {
    outline: 2px solid var(--light-color);
    outline-offset: 3px;
  }
}
</style>
