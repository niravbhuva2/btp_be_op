using btp.op as bo from '../db/data-model';


service ConsumptionService {

    @requires: 'authenticated-user'
    entity Order     as select from bo.ORDER;

    entity Suppliers as select from bo.Suppliers;
}
