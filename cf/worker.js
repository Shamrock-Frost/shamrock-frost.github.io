// brendan.phd: the static files (cf/dist, staged by cf/deploy.nu) are served as assets.
// This script only runs for www.brendan.phd, which it sends to the bare domain.
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (url.hostname === "www.brendan.phd") {
      url.hostname = "brendan.phd";
      return Response.redirect(url.toString(), 301);
    }
    return env.ASSETS.fetch(request);
  },
};
