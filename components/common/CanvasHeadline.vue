<template>
  <!-- outer span: scroll trigger, inner span: MSDF text (Canvas3 reads its raw text, keep it a plain string) -->
  <span v-canvas3-scroll-action="scrollOptions" class="canvas-headline">
    <span
      v-canvas3-text="{ shaderName: 'textBlur', uniforms: textUniforms }"
      class="canvas-headline-text"
      >{{ text }}</span
    >
  </span>
</template>

<script setup lang="ts">
const props = withDefaults(
  defineProps<{
    text: string;
    // part of the viewport height (from the top) the headline has to enter to reveal
    activeRange?: number;
    // seconds of the blur-in reveal (uAniInText 0 -> 1)
    duration?: number;
    // seconds to wait after the headline enters the range
    delay?: number;
  }>(),
  { activeRange: 0.9, duration: 2, delay: 0 },
);

const textIn = ref(false);
let delayTimeout: ReturnType<typeof setTimeout> | undefined;

const textUniforms = computed(() => ({
  uAniInText: {
    value: textIn.value ? 1 : 0,
    duration: props.duration,
    ease: "power1.out",
  },
}));

const scrollOptions = {
  activeRange: props.activeRange,
  activateOnce: true,
  activateCallback: () => {
    delayTimeout = setTimeout(() => {
      textIn.value = true;
    }, props.delay * 1000);
  },
};

onBeforeUnmount(() => clearTimeout(delayTimeout));
</script>

<style lang="scss" scoped>
.canvas-headline,
.canvas-headline-text {
  display: inline-block;
}
</style>
