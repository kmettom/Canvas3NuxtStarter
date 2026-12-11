<template>
  <div>
    <div
      v-canvas3-scroll-action="setSectionActivationOptions('home', false)"
      class="page-section"
      data-nav-id="home"
    >
      <SectionHero />
    </div>
    <!--    <div-->
    <!--      v-canvas3-scroll-action="setSectionActivationOptions('about', false)"-->
    <!--      class="page-section"-->
    <!--      data-nav-id="about"-->
    <!--    >-->
    <!--      <SectionAbout />-->
    <!--    </div>-->
    <div
      v-canvas3-scroll-action="setSectionActivationOptions('examples', false)"
      class="page-section"
      data-nav-id="examples"
    >
      <SectionExamples />
    </div>
    <div
      v-canvas3-scroll-action="
        setSectionActivationOptions('performance', false)
      "
      class="page-section"
      data-nav-id="performance"
    >
      <SectionPerformance />
    </div>
    <div
      v-canvas3-scroll-action="setSectionActivationOptions('ai-ready', false)"
      class="page-section"
      data-nav-id="ai-ready"
    >
      <SectionAiReady />
    </div>
    <div
      v-canvas3-scroll-action="setSectionActivationOptions('playground', true)"
      class="page-section"
      data-nav-id="playground"
    >
      <SectionPlayground />
    </div>
    <!--    <div-->
    <!--      v-canvas3-scroll-action="setSectionActivationOptions('support', true)"-->
    <!--      class="page-section"-->
    <!--      data-nav-id="support"-->
    <!--    >-->
    <!--      <SectionSupport />-->
    <!--    </div>-->
    <div
      v-canvas3-scroll-action="setSectionActivationOptions('contact', true)"
      class="page-section"
      data-nav-id="contact"
    >
      <SectionContact />
    </div>
    <div>
      <Footer />
    </div>
  </div>
</template>

<script setup lang="ts">
import SectionExamples from "~/components/home/SectionExamples.vue";
import SectionHero from "~/components/home/SectionHero.vue";
// import SectionAbout from "~/components/home/SectionAbout.vue";
import SectionContact from "~/components/home/SectionContact.vue";
import Footer from "~/components/common/Footer.vue";
import SectionPlayground from "~/components/home/SectionPlayground.vue";
import SectionPerformance from "~/components/home/SectionPerformance.vue";
import SectionAiReady from "~/components/home/SectionAiReady.vue";
// import SectionSupport from "~/components/home/SectionSupport.vue";

const navigationStore = useNavigationStore();

// A section is "in view" from when its top passes this line (fraction of the
// viewport height from the top) until its bottom leaves the top of the screen.
// Sections are stacked, so the lowest one in view is the one under the line:
// that one is active, whichever order the enter/leave callbacks fire in.
const NAV_REFERENCE_LINE = 0.3;

// section id -> its nav contrast
const sectionsInView = new Map<string, boolean>();

const updateActiveSection = () => {
  const sectionId = navigationStore.navigationItems
    .map((item) => item.id)
    .reverse()
    .find((id) => sectionsInView.has(id));
  if (!sectionId) return;
  navigationStore.setActiveNavItem(sectionId);
  navigationStore.setNavContrast(sectionsInView.get(sectionId)!);
};

const setSectionActivationOptions = (
  sectionId: string,
  sectionContrast: boolean,
) => {
  return {
    trackOnly: true,
    activeRange: NAV_REFERENCE_LINE,
    activateCallback: () => {
      sectionsInView.set(sectionId, sectionContrast);
      updateActiveSection();
    },
    deactivateCallback: () => {
      sectionsInView.delete(sectionId);
      updateActiveSection();
    },
  };
};
</script>

<style lang="scss"></style>
