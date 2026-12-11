<template>
  <div ref="heroRef" class="hero-section-wrapper">
    <Container additional-class="hero-section">
      <h1 class="heading-1 hero-title" aria-label="Canvas3">
        <span
          v-canvas3-text="{ shaderName: 'textBlur', uniforms: titleUniforms }"
          class="hero-title-text"
          >CANVAS3</span
        >
      </h1>

      <p class="hero-summary hero-animate">
        Canvas3 is a Nuxt module for WebGL animation. Add scroll, hover and
        image effects to any page — and keep your content in Sanity.
      </p>

      <div class="hero-actions hero-animate">
        <!--        <button-->
        <!--          type="button"-->
        <!--          class="hero-btn hero-btn-primary"-->
        <!--          @click="goToSection('about')"-->
        <!--        >-->
        <!--          Get started-->
        <!--        </button>-->
        <!--        <button-->
        <!--          type="button"-->
        <!--          class="hero-btn hero-btn-secondary"-->
        <!--          @click="goToSection('examples')"-->
        <!--        >-->
        <!--          See examples-->
        <!--        </button>-->
      </div>

      <div class="hero-install hero-animate">
        <code class="hero-install-cmd">{{ installCommand }}</code>
        <button
          type="button"
          class="hero-install-copy"
          :aria-label="copied ? 'Copied' : 'Copy install command'"
          @click="copyInstall"
        >
          {{ copied ? "Copied" : "Copy" }}
        </button>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import gsap from "gsap";
import { pageTransition } from "~/utils/animations/pageTransition";

const installCommand = "npm i @canvas3/nuxt three gsap";

const heroRef = ref<HTMLElement | null>(null);
const navigationStore = useNavigationStore();

// const goToSection = (sectionId: string) => {
//   Canvas3.scrollToElBySelector(
//     `.page-section[data-nav-id="${sectionId}"]`,
//     0.75,
//   );
// };

const copied = ref(false);
let copiedTimeout: ReturnType<typeof setTimeout> | undefined;

const copyInstall = async () => {
  try {
    await navigator.clipboard.writeText(installCommand);
    copied.value = true;
    clearTimeout(copiedTimeout);
    copiedTimeout = setTimeout(() => (copied.value = false), 1500);
  } catch {
    // clipboard unavailable (insecure context) – user can still select the text
  }
};

const titleIn = ref(false);
let titleTimeout: ReturnType<typeof setTimeout> | undefined;
const titleUniforms = computed(() => ({
  uAniInText: {
    value: titleIn.value ? 1 : 0,
    duration: 2,
    ease: "power1.out",
  },
}));

const heroSectionAnimation = () => {
  const delay = navigationStore.webFirstLoadDone
    ? pageTransition.setup.duration * 2.5
    : 0.1;

  titleTimeout = setTimeout(() => {
    titleIn.value = true;
  }, delay * 1000);

  const els = heroRef.value?.querySelectorAll(".hero-animate");
  if (!els?.length) return;

  gsap.from(els, {
    opacity: 0,
    y: 24,
    duration: 0.8,
    ease: "power3.out",
    stagger: 0.08,
    delay,
  });
};

onMounted(() => {
  heroSectionAnimation();
});

onBeforeUnmount(() => {
  clearTimeout(copiedTimeout);
  clearTimeout(titleTimeout);
});
</script>

<style lang="scss" scoped>
.hero-section-wrapper {
  position: relative;
  display: flex;
  align-items: center;
  min-height: 100vh;
  min-height: 100svh;
}

.hero-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
  padding: 150px 20px 125px;
  text-align: center;
  color: var(--light-color);
  box-sizing: border-box;
}

.hero-title {
  opacity: 0;
  color: var(--light-color);
  font-size: 300px;
}

// the MSDF mesh draws the glyphs; Canvas3 makes this HTML text transparent once the mesh is added
.hero-title-text {
  display: inline-block;
}

.hero-summary {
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

.hero-actions {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 14px;
  margin-top: 36px;
}

.hero-btn {
  @include body-font-bold;
  padding: 13px 26px;
  font-size: 15px;
  line-height: 1;
  border-radius: 999px;
  border: 1.5px solid var(--light-color);
  cursor: pointer;
  transition:
    background-color 0.25s ease,
    color 0.25s ease;

  &:focus-visible {
    outline: 2px solid var(--light-color);
    outline-offset: 3px;
  }
}

.hero-btn-primary {
  color: var(--dark-color);
  background-color: var(--light-color);

  &:hover {
    background-color: transparent;
    color: var(--light-color);
  }
}

.hero-btn-secondary {
  color: var(--light-color);
  background-color: transparent;

  &:hover {
    background-color: var(--light-color);
    color: var(--dark-color);
  }
}

.hero-install {
  display: inline-flex;
  align-items: center;
  gap: 12px;
  max-width: 100%;
  margin-top: 36px;
  padding: 6px 6px 6px 18px;
  box-sizing: border-box;
  border-radius: 999px;
  background-color: color-mix(
    in srgb,
    var(--dark-color) 92%,
    var(--light-color)
  );
  border: 1px solid
    color-mix(in srgb, var(--dark-color) 82%, var(--light-color));
}

.hero-install-cmd {
  overflow-x: auto;
  white-space: nowrap;
  font-family:
    ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    monospace;
  font-size: 13px;
  color: var(--light-color);
  user-select: all;
}

.hero-install-copy {
  @include body-font-bold;
  flex-shrink: 0;
  padding: 7px 12px;
  font-size: 12px;
  line-height: 1;
  color: var(--light-color);
  background-color: color-mix(
    in srgb,
    var(--dark-color) 85%,
    var(--light-color)
  );
  border: none;
  border-radius: 999px;
  cursor: pointer;
  transition: background-color 0.2s ease;

  &:hover {
    background-color: color-mix(
      in srgb,
      var(--dark-color) 75%,
      var(--light-color)
    );
  }

  &:focus-visible {
    outline: 2px solid var(--light-color);
    outline-offset: 2px;
  }
}
</style>
