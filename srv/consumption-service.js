const cds = require("@sap/cds");

module.exports = cds.service.impl((srv) => {
  srv.on("READ", "Suppliers", async (req) => {
    const bupa = await cds.connect.to("API_BUSINESS_PARTNER");
    console.log(`service -${JSON.stringify(bupa)}`);

    var la_res = await bupa.run(req.query);
    return la_res;
  });
});
