<template>
  <div class="ai-ready-section">
    <Container>
      <div class="ai-ready-head">
        <h2 class="heading-2 ai-ready-headline">
          <!-- one headline per word: the MSDF font has no space glyph -->
          <CanvasHeadline text="AI" />
          <CanvasHeadline text="READY" :delay="0.15" class="headline-word" />
        </h2>
        <p class="ai-ready-intro body-m">
          Canvas3 ships a Claude Code plugin with a skill that teaches coding
          agents the setup, directives, shader uniforms and API.
        </p>
      </div>

      <div class="ai-ready-cards">
        <div class="ai-card ai-card-prompt">
          <p class="ai-card-label">PROMPT</p>
          <p class="ai-card-prompt-text">
            “Add a wave shader to the hero image that reveals it on scroll.”
          </p>
        </div>

        <div class="ai-card ai-card-code">
          <p class="ai-card-label">CODE</p>
          <pre class="ai-card-code-text"><code>{{ codeExample }}</code></pre>
        </div>

        <div class="ai-card ai-card-result">
          <p class="ai-card-label">LIVE RESULT</p>
          <div class="ai-card-result-placeholder">Rendered mesh</div>
        </div>
      </div>

      <div class="ai-install">
        <code class="ai-install-command">{{ installCommand }}</code>
        <button
          type="button"
          class="ai-install-copy"
          :aria-label="copied ? 'Copied' : 'Copy install command'"
          @click="copyInstallCommand"
        >
          {{ copied ? "Copied" : "Copy" }}
        </button>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";

const installCommand =
  "/plugin install canvas3-nuxt --marketplace kmettom/Canvas3Nuxt";

const codeExample = `<img
  v-canvas3-image="{
    shaderName: 'wave',
  }"
  src="/images/hero.jpg"
>`;

const copied = ref(false);
let copiedTimeout: ReturnType<typeof setTimeout> | undefined;

const copyInstallCommand = async () => {
  try {
    await navigator.clipboard.writeText(installCommand);
    copied.value = true;
    clearTimeout(copiedTimeout);
    copiedTimeout = setTimeout(() => (copied.value = false), 1500);
  } catch {
    // clipboard unavailable (insecure context) – user can still select the text
  }
};

onBeforeUnmount(() => clearTimeout(copiedTimeout));
</script>

<style lang="scss" scoped>
.ai-ready-section {
  // surfaces from the design, derived from the site palette
  --ai-surface: color-mix(in srgb, var(--dark-color) 93%, var(--light-color));
  --ai-surface-raised: color-mix(
    in srgb,
    var(--dark-color) 90%,
    var(--light-color)
  );
  --ai-surface-code: color-mix(in srgb, var(--dark-color) 70%, black);
  --ai-border: color-mix(in srgb, var(--dark-color) 84%, var(--light-color));
  --ai-muted: color-mix(in srgb, var(--light-color) 65%, var(--dark-color));
  --ai-mono:
    ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    monospace;

  position: relative;
  padding-bottom: 100px;
}

.heading-2 {
  padding-top: 50px;
  padding-bottom: 20px;
}

.ai-ready-headline {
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

.ai-ready-intro {
  max-width: 640px;
  color: var(--ai-muted);
  padding-bottom: 48px;
}

.ai-ready-cards {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 24px;
  align-items: stretch;
  @include respond-width($w-s) {
    grid-template-columns: 1fr;
    gap: 16px;
  }
}

.ai-card {
  display: flex;
  flex-direction: column;
  gap: 16px;
  min-width: 0;
  padding: 24px;
  border-radius: 16px;
  background: var(--ai-surface);
  overflow: hidden;
}

.ai-card-code {
  background: var(--ai-surface-code);
}

.ai-card-label {
  font-family: var(--ai-mono);
  font-size: 13px;
  color: var(--ai-muted);
}

.ai-card-prompt-text {
  @include body-font;
  font-size: 18px;
  line-height: 1.55;
}

.ai-card-code-text {
  margin: 0;
  font-family: var(--ai-mono);
  font-size: 14px;
  line-height: 1.6;
  white-space: pre;
  overflow-x: auto;

  code {
    font: inherit;
  }
}

.ai-card-result-placeholder {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 160px;
  border-radius: 12px;
  background: var(--ai-surface-raised);
  @include body-font;
  font-size: 14px;
  color: var(--ai-muted);
}

.ai-install {
  display: inline-flex;
  align-items: center;
  gap: 16px;
  max-width: 100%;
  margin-top: 48px;
  padding: 8px 8px 8px 20px;
  border: 1px solid var(--ai-border);
  border-radius: 999px;
}

.ai-install-command {
  min-width: 0;
  font-family: var(--ai-mono);
  font-size: 14px;
  white-space: nowrap;
  overflow-x: auto;
  @include respond-width($w-xs) {
    font-size: 12px;
  }
}

.ai-install-copy {
  flex-shrink: 0;
  padding: 6px 12px;
  border: none;
  border-radius: 999px;
  background: var(--ai-surface);
  color: inherit;
  @include body-font-bold;
  font-size: 13px;
  cursor: pointer;
  transition: background 0.2s;

  &:hover,
  &:focus-visible {
    background: var(--ai-border);
  }
}
</style>
