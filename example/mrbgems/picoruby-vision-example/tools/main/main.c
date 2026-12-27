/* Opens the VM and exits. picorb_vm_init() runs the top-level code of every
 * gem's mrblib, so app.rb of this gem runs there. */
#include "picoruby.h"
#include <stdint.h>

#ifndef HEAP_SIZE
#define HEAP_SIZE (1024 * 6400)
#endif
static uint8_t vm_heap[HEAP_SIZE] __attribute__((aligned(8)));

extern mrb_state *global_mrb; /* defined in mruby-compiler */

int
main(int argc, char **argv)
{
  mrb_state *vm = NULL;
  picorb_vm_init(vm_heap, HEAP_SIZE);
  return 0;
}
