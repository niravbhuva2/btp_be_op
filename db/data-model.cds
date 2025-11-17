namespace btp.op;

using {API_BUSINESS_PARTNER as bupa} from '../srv/external/API_BUSINESS_PARTNER';
using {
    cuid,
    managed
} from '@sap/cds/common';

entity ORDER : cuid, managed {
    DESCRIPTION : String(255);
    SUPPER_ID   : String(255)
}

entity Suppliers as
    projection on bupa.A_BusinessPartner {
        key BusinessPartner          as ID,
            BusinessPartnerFullName  as fullName,
            BusinessPartnerIsBlocked as isBlocked
    }
          