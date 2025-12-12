const cds = require("@sap/cds");
const axios = require("axios");

// module.exports = async (srv) => 
// {        
//     // Using CDS API      
//     const Z301617_BTP_ODATA_SRV = await cds.connect.to("Z301617_BTP_ODATA_SRV"); 
//       this.on('READ', 'z301617_EKKOTABLESet', req => Z301617_BTP_ODATA_SRV.run(req.query)); 
// }

module.exports = cds.service.impl(async function () {

    const Z301617_BTP_ODATA_SRV = await cds.connect.to("Z301617_BTP_ODATA_SRV"); 
    this.on('READ', 'z301617_EKKOTABLESet', req => Z301617_BTP_ODATA_SRV.run(req.query)); 

 const NORTHWIND_BASE = "https://services.odata.org/V4/Northwind/Northwind.svc";

    // 📌 Handle Products READ
    this.on("READ", "Products", async () => {
        try {
            const res = await axios.get(`${NORTHWIND_BASE}/Products?$format=json`);

            // OData V4 returns JSON in:
            // { value : [ ... ] }
            console.log(res.data)
            return res.data.value.map(p => ({
                ProductID: p.ProductID,
                ProductName: p.ProductName,
                UnitPrice: p.UnitPrice,
                QuantityPerUnit: p.QuantityPerUnit
            }));

        } catch (err) {
            console.error("Error fetching Products:", err.message);
            return [];
        }
    });

    // 📌 Handle Categories READ
    this.on("READ", "Categories", async () => {
        try {
            const res = await axios.get(`${NORTHWIND_BASE}/Categories?$format=json`);

            return res.data.value.map(c => ({
                CategoryID: c.CategoryID,
                CategoryName: c.CategoryName,
                Description: c.Description
            }));

        } catch (err) {
            console.error("Error fetching Categories:", err.message);
            return [];
        }
    });

});
