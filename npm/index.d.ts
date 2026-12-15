declare module '@apiverve/ipocalendar' {
  export interface ipocalendarOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface ipocalendarResponse {
    status: string;
    error: string | null;
    data: IPOCalendarData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface IPOCalendarData {
      from:         Date | null;
      to:           Date | null;
      status:       null | string;
      count:        number | null;
      totalMatches: number | null;
      ipos:         IPO[];
      dataThrough:  Date | null;
  }
  
  interface IPO {
      company:              null | string;
      cik:                  number | null;
      ticker:               null | string;
      exchange:             null | string;
      status:               null | string;
      formType:             null | string;
      firstFilingDate:      Date | null;
      latestFilingDate:     Date | null;
      effectiveDate:        Date | null;
      pricedDate:           Date | null;
      withdrawnDate:        null;
      amendmentCount:       number | null;
      priceLow:             number | null;
      priceHigh:            number | null;
      offerPrice:           number | null;
      sharesOffered:        number | null;
      dealSize:             number | null;
      dealSizeEstimated:    boolean | null;
      isSpac:               boolean | null;
      industry:             null | string;
      sicCode:              number | null;
      stateOfIncorporation: null | string;
      registrationURL:      null | string;
      prospectusURL:        null | string;
  }

  export default class ipocalendarWrapper {
    constructor(options: ipocalendarOptions);

    execute(callback: (error: any, data: ipocalendarResponse | null) => void): Promise<ipocalendarResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: ipocalendarResponse | null) => void): Promise<ipocalendarResponse>;
    execute(query?: Record<string, any>): Promise<ipocalendarResponse>;
  }
}
