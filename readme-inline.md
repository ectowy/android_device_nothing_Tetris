Run This IF build fails

F=~/vendor/lineage/build/tasks/kernel.mk
grep -q -- --nokmi_symbol_list_violations_check "$F" || sed -i 's|^\([[:space:]]*\)//\$(KERNEL_SRC):\$(TARGET_KERNEL_PLATFORM_TARGET)_dist \\$|\1$(if $(filter --nokmi_symbol_list_violations_check,$(TARGET_KERNEL_BAZEL_FLAGS)),--nokmi_symbol_list_violations_check) \\\n&|' "$F"
git -C ~/vendor/lineage --no-pager diff -- build/tasks/kernel.mk
