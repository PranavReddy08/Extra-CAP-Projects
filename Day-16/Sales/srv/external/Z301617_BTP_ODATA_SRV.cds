/* checksum : 0e4a5b7687f969a8ce4acf790d45bd79 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.supported.formats : 'atom json xlsx'
service Z301617_BTP_ODATA_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.content.version : '1'
  entity z301617_EKKOTABLESet {
    @sap.unicode : 'false'
    @sap.label : 'Client'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Mandt : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Purchasing Doc.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Ebeln : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Company Code'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Bukrs : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Purchasing Org.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Ekorg : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Statu : String(1) not null;
  };
};

