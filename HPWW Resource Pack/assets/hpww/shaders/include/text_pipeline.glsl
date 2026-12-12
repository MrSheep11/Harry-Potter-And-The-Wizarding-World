#include <hpww:text_pipeline_version.glsl>

#if HPWW_TEXT_LEGACY_PIPELINE
    #if defined(IS_GUI)
        #define HPWW_TEXT_GUI
    #elif !defined(IS_SEE_THROUGH)
        #define HPWW_TEXT_LIT
    #endif
#elif defined(AFFECTED_BY_FOG_AND_LIGHT)
    #define HPWW_TEXT_LIT
#else
    #define HPWW_TEXT_GUI
#endif
