/* The C ABI of ext/PicoRubyVision without Vision and without a camera. The path of an image chooses the result:
 *   "missing"  an image that cannot be read
 *   "broken"   a request that fails
 *   others     the text "text of <path>", and one face followed by a face of zeros
 * A snapshot tells what start was called with, as the state "<front>|<interval_ms>|<text_interval_ms>". */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static const char *FACES = "0.1\t0.2\t0.3\t0.4\t0.5\t-0.6\t0.7\t0.8\n0\t0\t0\t0\t0\t0\t0\t0";
static char state[64] = "stopped";
static int running = 0;
static int64_t seq = 0;

static int32_t
analyze(const char *path, char **out, const char *result)
{
  char buffer[256];
  if (strcmp(path, "missing") == 0) {
    *out = strdup("cannot read image: missing");
    return 1;
  }
  if (strcmp(path, "broken") == 0) {
    *out = strdup("request failed");
    return 2;
  }
  snprintf(buffer, sizeof(buffer), "text of %s", path);
  *out = strdup(result ? result : buffer);
  return 0;
}

int32_t
pv_recognize_text(const char *path, char **out)
{
  return analyze(path, out, NULL);
}

int32_t
pv_detect_faces(const char *path, char **out)
{
  return analyze(path, out, strcmp(path, "empty") == 0 ? "" : FACES);
}

void
pv_camera_start(int32_t front, int64_t interval_ms, int64_t text_interval_ms)
{
  snprintf(state, sizeof(state), "%d|%lld|%lld", (int)front, (long long)interval_ms, (long long)text_interval_ms);
  running = 1;
}

void
pv_camera_stop(void)
{
  snprintf(state, sizeof(state), "stopped");
  running = 0;
}

int64_t
pv_camera_snapshot(char **state_out, char **faces, char **text)
{
  *state_out = strdup(state);
  *faces = strdup(running ? FACES : "");
  *text = strdup(running ? "seen" : "");
  return ++seq;
}
