<template>
  <div class="performance-section">
    <Container>
      <h2 class="heading-2 performance-headline">
        <CanvasHeadline text="PERFORMANCE" />
      </h2>
      <p class="performance-intro body-m">
        One render loop, frame-rate independent easing, no wasted renders.
      </p>
      <div
        v-canvas3-scroll-action="{
          activeRange: 0.85,
          activateOnce: true,
          activateCallback: statsAniCallback,
        }"
        class="stats-row"
      >
        <div v-for="stat in stats" :key="stat.value" class="stat-card">
          <div class="stat-value">{{ stat.value }}</div>
          <p class="stat-label body-m">{{ stat.label }}</p>
        </div>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";
import { gsap } from "gsap";
import type { ScrollActionBinding } from "@canvas3/nuxt";

const stats = [
  {
    value: "1",
    label: "requestAnimationFrame loop shared by scroll, meshes and GSAP",
  },
  {
    value: "120",
    label: "Hz — same easing feel at 30, 60 and 120 fps",
  },
  {
    value: "100",
    label: "Lighthouse for base setup",
  },
];

const statsAniCallback = (item: ScrollActionBinding) => {
  const cards = item.elNode?.querySelectorAll(".stat-card");
  if (!cards?.length) return;
  gsap.fromTo(
    cards,
    { y: 30, opacity: 0 },
    { y: 0, opacity: 1, duration: 0.5, stagger: 0.12, ease: "power2.out" },
  );
};
</script>

<style lang="scss" scoped>
.performance-section {
  position: relative;
  padding-bottom: 100px;
}

.heading-2 {
  padding-top: 50px;
  padding-bottom: 20px;
}

.performance-headline {
  font-size: 140px;
  @include respond-width($w-m-s) {
    font-size: 110px;
  }
  @include respond-width($w-s) {
    font-size: 90px;
  }
  @include respond-width($w-xs) {
    font-size: 64px;
  }
}

.headline-word {
  padding-left: 0.2em;
}

.performance-intro {
  opacity: 0.7;
  padding-bottom: 50px;
}

.stats-row {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 28px;
  align-items: stretch;
  @include respond-width($w-s) {
    grid-template-columns: 1fr;
    gap: 16px;
  }
}

.stat-card {
  opacity: 0;
  padding: 32px;
  border: 1px solid rgba(235, 235, 235, 0.15);
  border-radius: 14px;
  @include respond-width($w-xs) {
    padding: 24px;
  }
}

.stat-value {
  @include header-font;
  font-size: 80px;
  line-height: 100%;
  padding-bottom: 20px;
  @include respond-width($w-m-s) {
    font-size: 64px;
  }
  @include respond-width($w-xs) {
    font-size: 52px;
  }
}

.stat-label {
  opacity: 0.7;
}
</style>
