{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr
  ( module Ecommerce.Service.Stripr.Types
  , module Ecommerce.Service.Stripr.Client
  , allStripeEndpoints
  , allStripeEndpointCount
  , stripeResourceNames
  , dispatchStripeEndpoint
  ) where

import Data.Text (Text)
import qualified Data.Text as T
import Data.Aeson (Value)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Types
import Ecommerce.Service.Stripr.Client
import qualified Ecommerce.Service.Stripr.Resources.Account as R
import qualified Ecommerce.Service.Stripr.Resources.AccountLinks as R
import qualified Ecommerce.Service.Stripr.Resources.AccountSessions as R
import qualified Ecommerce.Service.Stripr.Resources.Accounts as R
import qualified Ecommerce.Service.Stripr.Resources.ApplePay as R
import qualified Ecommerce.Service.Stripr.Resources.ApplicationFees as R
import qualified Ecommerce.Service.Stripr.Resources.Apps as R
import qualified Ecommerce.Service.Stripr.Resources.Balance as R
import qualified Ecommerce.Service.Stripr.Resources.BalanceSettings as R
import qualified Ecommerce.Service.Stripr.Resources.BalanceTransactions as R
import qualified Ecommerce.Service.Stripr.Resources.Billing as R
import qualified Ecommerce.Service.Stripr.Resources.BillingPortal as R
import qualified Ecommerce.Service.Stripr.Resources.Charges as R
import qualified Ecommerce.Service.Stripr.Resources.Checkout as R
import qualified Ecommerce.Service.Stripr.Resources.Climate as R
import qualified Ecommerce.Service.Stripr.Resources.ConfirmationTokens as R
import qualified Ecommerce.Service.Stripr.Resources.CountrySpecs as R
import qualified Ecommerce.Service.Stripr.Resources.Coupons as R
import qualified Ecommerce.Service.Stripr.Resources.CreditNotes as R
import qualified Ecommerce.Service.Stripr.Resources.CustomerSessions as R
import qualified Ecommerce.Service.Stripr.Resources.Customers as R
import qualified Ecommerce.Service.Stripr.Resources.Disputes as R
import qualified Ecommerce.Service.Stripr.Resources.Entitlements as R
import qualified Ecommerce.Service.Stripr.Resources.EphemeralKeys as R
import qualified Ecommerce.Service.Stripr.Resources.Events as R
import qualified Ecommerce.Service.Stripr.Resources.ExchangeRates as R
import qualified Ecommerce.Service.Stripr.Resources.ExternalAccounts as R
import qualified Ecommerce.Service.Stripr.Resources.FileLinks as R
import qualified Ecommerce.Service.Stripr.Resources.Files as R
import qualified Ecommerce.Service.Stripr.Resources.FinancialConnections as R
import qualified Ecommerce.Service.Stripr.Resources.Forwarding as R
import qualified Ecommerce.Service.Stripr.Resources.Identity as R
import qualified Ecommerce.Service.Stripr.Resources.InvoicePayments as R
import qualified Ecommerce.Service.Stripr.Resources.InvoiceRenderingTemplates as R
import qualified Ecommerce.Service.Stripr.Resources.Invoiceitems as R
import qualified Ecommerce.Service.Stripr.Resources.Invoices as R
import qualified Ecommerce.Service.Stripr.Resources.Issuing as R
import qualified Ecommerce.Service.Stripr.Resources.LinkAccountSessions as R
import qualified Ecommerce.Service.Stripr.Resources.LinkedAccounts as R
import qualified Ecommerce.Service.Stripr.Resources.Mandates as R
import qualified Ecommerce.Service.Stripr.Resources.PaymentAttemptRecords as R
import qualified Ecommerce.Service.Stripr.Resources.PaymentIntents as R
import qualified Ecommerce.Service.Stripr.Resources.PaymentLinks as R
import qualified Ecommerce.Service.Stripr.Resources.PaymentMethodConfigurations as R
import qualified Ecommerce.Service.Stripr.Resources.PaymentMethodDomains as R
import qualified Ecommerce.Service.Stripr.Resources.PaymentMethods as R
import qualified Ecommerce.Service.Stripr.Resources.PaymentRecords as R
import qualified Ecommerce.Service.Stripr.Resources.Payouts as R
import qualified Ecommerce.Service.Stripr.Resources.Plans as R
import qualified Ecommerce.Service.Stripr.Resources.Prices as R
import qualified Ecommerce.Service.Stripr.Resources.ProductCatalog as R
import qualified Ecommerce.Service.Stripr.Resources.Products as R
import qualified Ecommerce.Service.Stripr.Resources.PromotionCodes as R
import qualified Ecommerce.Service.Stripr.Resources.Quotes as R
import qualified Ecommerce.Service.Stripr.Resources.Radar as R
import qualified Ecommerce.Service.Stripr.Resources.Refunds as R
import qualified Ecommerce.Service.Stripr.Resources.Reporting as R
import qualified Ecommerce.Service.Stripr.Resources.Reviews as R
import qualified Ecommerce.Service.Stripr.Resources.SetupAttempts as R
import qualified Ecommerce.Service.Stripr.Resources.SetupIntents as R
import qualified Ecommerce.Service.Stripr.Resources.ShippingRates as R
import qualified Ecommerce.Service.Stripr.Resources.Sigma as R
import qualified Ecommerce.Service.Stripr.Resources.Sources as R
import qualified Ecommerce.Service.Stripr.Resources.SubscriptionItems as R
import qualified Ecommerce.Service.Stripr.Resources.SubscriptionSchedules as R
import qualified Ecommerce.Service.Stripr.Resources.Subscriptions as R
import qualified Ecommerce.Service.Stripr.Resources.Tax as R
import qualified Ecommerce.Service.Stripr.Resources.TaxCodes as R
import qualified Ecommerce.Service.Stripr.Resources.TaxIds as R
import qualified Ecommerce.Service.Stripr.Resources.TaxRates as R
import qualified Ecommerce.Service.Stripr.Resources.Terminal as R
import qualified Ecommerce.Service.Stripr.Resources.TestHelpers as R
import qualified Ecommerce.Service.Stripr.Resources.ThreeDSecure as R
import qualified Ecommerce.Service.Stripr.Resources.Tokens as R
import qualified Ecommerce.Service.Stripr.Resources.Topups as R
import qualified Ecommerce.Service.Stripr.Resources.Transfers as R
import qualified Ecommerce.Service.Stripr.Resources.Treasury as R
import qualified Ecommerce.Service.Stripr.Resources.WebhookEndpoints as R

allStripeEndpoints :: [StripeEndpoint]
allStripeEndpoints = concat
  [ R.accountEndpoints
  , R.accountLinksEndpoints
  , R.accountSessionsEndpoints
  , R.accountsEndpoints
  , R.applePayEndpoints
  , R.applicationFeesEndpoints
  , R.appsEndpoints
  , R.balanceEndpoints
  , R.balanceSettingsEndpoints
  , R.balanceTransactionsEndpoints
  , R.billingEndpoints
  , R.billingPortalEndpoints
  , R.chargesEndpoints
  , R.checkoutEndpoints
  , R.climateEndpoints
  , R.confirmationTokensEndpoints
  , R.countrySpecsEndpoints
  , R.couponsEndpoints
  , R.creditNotesEndpoints
  , R.customerSessionsEndpoints
  , R.customersEndpoints
  , R.disputesEndpoints
  , R.entitlementsEndpoints
  , R.ephemeralKeysEndpoints
  , R.eventsEndpoints
  , R.exchangeRatesEndpoints
  , R.externalAccountsEndpoints
  , R.fileLinksEndpoints
  , R.filesEndpoints
  , R.financialConnectionsEndpoints
  , R.forwardingEndpoints
  , R.identityEndpoints
  , R.invoicePaymentsEndpoints
  , R.invoiceRenderingTemplatesEndpoints
  , R.invoiceitemsEndpoints
  , R.invoicesEndpoints
  , R.issuingEndpoints
  , R.linkAccountSessionsEndpoints
  , R.linkedAccountsEndpoints
  , R.mandatesEndpoints
  , R.paymentAttemptRecordsEndpoints
  , R.paymentIntentsEndpoints
  , R.paymentLinksEndpoints
  , R.paymentMethodConfigurationsEndpoints
  , R.paymentMethodDomainsEndpoints
  , R.paymentMethodsEndpoints
  , R.paymentRecordsEndpoints
  , R.payoutsEndpoints
  , R.plansEndpoints
  , R.pricesEndpoints
  , R.productCatalogEndpoints
  , R.productsEndpoints
  , R.promotionCodesEndpoints
  , R.quotesEndpoints
  , R.radarEndpoints
  , R.refundsEndpoints
  , R.reportingEndpoints
  , R.reviewsEndpoints
  , R.setupAttemptsEndpoints
  , R.setupIntentsEndpoints
  , R.shippingRatesEndpoints
  , R.sigmaEndpoints
  , R.sourcesEndpoints
  , R.subscriptionItemsEndpoints
  , R.subscriptionSchedulesEndpoints
  , R.subscriptionsEndpoints
  , R.taxEndpoints
  , R.taxCodesEndpoints
  , R.taxIdsEndpoints
  , R.taxRatesEndpoints
  , R.terminalEndpoints
  , R.testHelpersEndpoints
  , R.threeDSecureEndpoints
  , R.tokensEndpoints
  , R.topupsEndpoints
  , R.transfersEndpoints
  , R.treasuryEndpoints
  , R.webhookEndpointsEndpoints
  ]

allStripeEndpointCount :: Int
allStripeEndpointCount = length allStripeEndpoints

stripeResourceNames :: [Text]
stripeResourceNames =
  [ "account"
  , "account_links"
  , "account_sessions"
  , "accounts"
  , "apple_pay"
  , "application_fees"
  , "apps"
  , "balance"
  , "balance_settings"
  , "balance_transactions"
  , "billing"
  , "billing_portal"
  , "charges"
  , "checkout"
  , "climate"
  , "confirmation_tokens"
  , "country_specs"
  , "coupons"
  , "credit_notes"
  , "customer_sessions"
  , "customers"
  , "disputes"
  , "entitlements"
  , "ephemeral_keys"
  , "events"
  , "exchange_rates"
  , "external_accounts"
  , "file_links"
  , "files"
  , "financial_connections"
  , "forwarding"
  , "identity"
  , "invoice_payments"
  , "invoice_rendering_templates"
  , "invoiceitems"
  , "invoices"
  , "issuing"
  , "link_account_sessions"
  , "linked_accounts"
  , "mandates"
  , "payment_attempt_records"
  , "payment_intents"
  , "payment_links"
  , "payment_method_configurations"
  , "payment_method_domains"
  , "payment_methods"
  , "payment_records"
  , "payouts"
  , "plans"
  , "prices"
  , "product_catalog"
  , "products"
  , "promotion_codes"
  , "quotes"
  , "radar"
  , "refunds"
  , "reporting"
  , "reviews"
  , "setup_attempts"
  , "setup_intents"
  , "shipping_rates"
  , "sigma"
  , "sources"
  , "subscription_items"
  , "subscription_schedules"
  , "subscriptions"
  , "tax"
  , "tax_codes"
  , "tax_ids"
  , "tax_rates"
  , "terminal"
  , "test_helpers"
  , "three_d_secure"
  , "tokens"
  , "topups"
  , "transfers"
  , "treasury"
  , "webhook_endpoints"
  ]

dispatchStripeEndpoint :: AppEnv -> Text -> StripeCall -> IO (Either Text Value)
dispatchStripeEndpoint env name call = case T.unpack name of
  "GetAccount" -> R.getaccount env call
  "PostAccountLinks" -> R.postaccountlinks env call
  "PostAccountSessions" -> R.postaccountsessions env call
  "GetAccounts" -> R.getaccounts env call
  "PostAccounts" -> R.postaccounts env call
  "DeleteAccountsAccount" -> R.deleteaccountsaccount env call
  "GetAccountsAccount" -> R.getaccountsaccount env call
  "PostAccountsAccount" -> R.postaccountsaccount env call
  "PostAccountsAccountBankAccounts" -> R.postaccountsaccountbankaccounts env call
  "DeleteAccountsAccountBankAccountsId" -> R.deleteaccountsaccountbankaccountsid env call
  "GetAccountsAccountBankAccountsId" -> R.getaccountsaccountbankaccountsid env call
  "PostAccountsAccountBankAccountsId" -> R.postaccountsaccountbankaccountsid env call
  "GetAccountsAccountCapabilities" -> R.getaccountsaccountcapabilities env call
  "GetAccountsAccountCapabilitiesCapability" -> R.getaccountsaccountcapabilitiescapability env call
  "PostAccountsAccountCapabilitiesCapability" -> R.postaccountsaccountcapabilitiescapability env call
  "GetAccountsAccountExternalAccounts" -> R.getaccountsaccountexternalaccounts env call
  "PostAccountsAccountExternalAccounts" -> R.postaccountsaccountexternalaccounts env call
  "DeleteAccountsAccountExternalAccountsId" -> R.deleteaccountsaccountexternalaccountsid env call
  "GetAccountsAccountExternalAccountsId" -> R.getaccountsaccountexternalaccountsid env call
  "PostAccountsAccountExternalAccountsId" -> R.postaccountsaccountexternalaccountsid env call
  "PostAccountsAccountLoginLinks" -> R.postaccountsaccountloginlinks env call
  "GetAccountsAccountPeople" -> R.getaccountsaccountpeople env call
  "PostAccountsAccountPeople" -> R.postaccountsaccountpeople env call
  "DeleteAccountsAccountPeoplePerson" -> R.deleteaccountsaccountpeopleperson env call
  "GetAccountsAccountPeoplePerson" -> R.getaccountsaccountpeopleperson env call
  "PostAccountsAccountPeoplePerson" -> R.postaccountsaccountpeopleperson env call
  "GetAccountsAccountPersons" -> R.getaccountsaccountpersons env call
  "PostAccountsAccountPersons" -> R.postaccountsaccountpersons env call
  "DeleteAccountsAccountPersonsPerson" -> R.deleteaccountsaccountpersonsperson env call
  "GetAccountsAccountPersonsPerson" -> R.getaccountsaccountpersonsperson env call
  "PostAccountsAccountPersonsPerson" -> R.postaccountsaccountpersonsperson env call
  "PostAccountsAccountReject" -> R.postaccountsaccountreject env call
  "PostAccountsAccountUnreject" -> R.postaccountsaccountunreject env call
  "GetApplePayDomains" -> R.getapplepaydomains env call
  "PostApplePayDomains" -> R.postapplepaydomains env call
  "DeleteApplePayDomainsDomain" -> R.deleteapplepaydomainsdomain env call
  "GetApplePayDomainsDomain" -> R.getapplepaydomainsdomain env call
  "GetApplicationFees" -> R.getapplicationfees env call
  "GetApplicationFeesFeeRefundsId" -> R.getapplicationfeesfeerefundsid env call
  "PostApplicationFeesFeeRefundsId" -> R.postapplicationfeesfeerefundsid env call
  "GetApplicationFeesId" -> R.getapplicationfeesid env call
  "PostApplicationFeesIdRefund" -> R.postapplicationfeesidrefund env call
  "GetApplicationFeesIdRefunds" -> R.getapplicationfeesidrefunds env call
  "PostApplicationFeesIdRefunds" -> R.postapplicationfeesidrefunds env call
  "GetAppsInstalls" -> R.getappsinstalls env call
  "PostAppsInstalls" -> R.postappsinstalls env call
  "GetAppsInstallsId" -> R.getappsinstallsid env call
  "PostAppsInstallsId" -> R.postappsinstallsid env call
  "PostAppsInstallsIdUninstall" -> R.postappsinstallsiduninstall env call
  "GetAppsSecrets" -> R.getappssecrets env call
  "PostAppsSecrets" -> R.postappssecrets env call
  "PostAppsSecretsDelete" -> R.postappssecretsdelete env call
  "GetAppsSecretsFind" -> R.getappssecretsfind env call
  "GetBalance" -> R.getbalance env call
  "GetBalanceHistory" -> R.getbalancehistory env call
  "GetBalanceHistoryId" -> R.getbalancehistoryid env call
  "GetBalanceSettings" -> R.getbalancesettings env call
  "PostBalanceSettings" -> R.postbalancesettings env call
  "GetBalanceTransactions" -> R.getbalancetransactions env call
  "GetBalanceTransactionsId" -> R.getbalancetransactionsid env call
  "GetBillingAlerts" -> R.getbillingalerts env call
  "PostBillingAlerts" -> R.postbillingalerts env call
  "GetBillingAlertsId" -> R.getbillingalertsid env call
  "PostBillingAlertsIdActivate" -> R.postbillingalertsidactivate env call
  "PostBillingAlertsIdArchive" -> R.postbillingalertsidarchive env call
  "PostBillingAlertsIdDeactivate" -> R.postbillingalertsiddeactivate env call
  "GetBillingCreditBalanceSummary" -> R.getbillingcreditbalancesummary env call
  "GetBillingCreditBalanceTransactions" -> R.getbillingcreditbalancetransactions env call
  "GetBillingCreditBalanceTransactionsId" -> R.getbillingcreditbalancetransactionsid env call
  "GetBillingCreditGrants" -> R.getbillingcreditgrants env call
  "PostBillingCreditGrants" -> R.postbillingcreditgrants env call
  "GetBillingCreditGrantsId" -> R.getbillingcreditgrantsid env call
  "PostBillingCreditGrantsId" -> R.postbillingcreditgrantsid env call
  "PostBillingCreditGrantsIdExpire" -> R.postbillingcreditgrantsidexpire env call
  "PostBillingCreditGrantsIdVoid" -> R.postbillingcreditgrantsidvoid env call
  "GetBillingFeedbackOptions" -> R.getbillingfeedbackoptions env call
  "PostBillingFeedbackOptions" -> R.postbillingfeedbackoptions env call
  "GetBillingFeedbackOptionsId" -> R.getbillingfeedbackoptionsid env call
  "PostBillingFeedbackOptionsId" -> R.postbillingfeedbackoptionsid env call
  "PostBillingFeedbackOptionsIdDeactivate" -> R.postbillingfeedbackoptionsiddeactivate env call
  "PostBillingMeterEventAdjustments" -> R.postbillingmetereventadjustments env call
  "PostBillingMeterEvents" -> R.postbillingmeterevents env call
  "GetBillingMeters" -> R.getbillingmeters env call
  "PostBillingMeters" -> R.postbillingmeters env call
  "GetBillingMetersId" -> R.getbillingmetersid env call
  "PostBillingMetersId" -> R.postbillingmetersid env call
  "PostBillingMetersIdDeactivate" -> R.postbillingmetersiddeactivate env call
  "GetBillingMetersIdEventSummaries" -> R.getbillingmetersideventsummaries env call
  "PostBillingMetersIdReactivate" -> R.postbillingmetersidreactivate env call
  "GetBillingPortalConfigurations" -> R.getbillingportalconfigurations env call
  "PostBillingPortalConfigurations" -> R.postbillingportalconfigurations env call
  "GetBillingPortalConfigurationsConfiguration" -> R.getbillingportalconfigurationsconfiguration env call
  "PostBillingPortalConfigurationsConfiguration" -> R.postbillingportalconfigurationsconfiguration env call
  "PostBillingPortalSessions" -> R.postbillingportalsessions env call
  "GetCharges" -> R.getcharges env call
  "PostCharges" -> R.postcharges env call
  "GetChargesSearch" -> R.getchargessearch env call
  "GetChargesCharge" -> R.getchargescharge env call
  "PostChargesCharge" -> R.postchargescharge env call
  "PostChargesChargeCapture" -> R.postchargeschargecapture env call
  "GetChargesChargeDispute" -> R.getchargeschargedispute env call
  "PostChargesChargeDispute" -> R.postchargeschargedispute env call
  "PostChargesChargeDisputeClose" -> R.postchargeschargedisputeclose env call
  "PostChargesChargeRefund" -> R.postchargeschargerefund env call
  "GetChargesChargeRefunds" -> R.getchargeschargerefunds env call
  "PostChargesChargeRefunds" -> R.postchargeschargerefunds env call
  "GetChargesChargeRefundsRefund" -> R.getchargeschargerefundsrefund env call
  "PostChargesChargeRefundsRefund" -> R.postchargeschargerefundsrefund env call
  "GetCheckoutSessions" -> R.getcheckoutsessions env call
  "PostCheckoutSessions" -> R.postcheckoutsessions env call
  "GetCheckoutSessionsSession" -> R.getcheckoutsessionssession env call
  "PostCheckoutSessionsSession" -> R.postcheckoutsessionssession env call
  "PostCheckoutSessionsSessionExpire" -> R.postcheckoutsessionssessionexpire env call
  "GetCheckoutSessionsSessionLineItems" -> R.getcheckoutsessionssessionlineitems env call
  "GetClimateOrders" -> R.getclimateorders env call
  "PostClimateOrders" -> R.postclimateorders env call
  "GetClimateOrdersOrder" -> R.getclimateordersorder env call
  "PostClimateOrdersOrder" -> R.postclimateordersorder env call
  "PostClimateOrdersOrderCancel" -> R.postclimateordersordercancel env call
  "GetClimateProducts" -> R.getclimateproducts env call
  "GetClimateProductsProduct" -> R.getclimateproductsproduct env call
  "GetClimateSuppliers" -> R.getclimatesuppliers env call
  "GetClimateSuppliersSupplier" -> R.getclimatesupplierssupplier env call
  "GetConfirmationTokensConfirmationToken" -> R.getconfirmationtokensconfirmationtoken env call
  "GetCountrySpecs" -> R.getcountryspecs env call
  "GetCountrySpecsCountry" -> R.getcountryspecscountry env call
  "GetCoupons" -> R.getcoupons env call
  "PostCoupons" -> R.postcoupons env call
  "DeleteCouponsCoupon" -> R.deletecouponscoupon env call
  "GetCouponsCoupon" -> R.getcouponscoupon env call
  "PostCouponsCoupon" -> R.postcouponscoupon env call
  "GetCreditNotes" -> R.getcreditnotes env call
  "PostCreditNotes" -> R.postcreditnotes env call
  "GetCreditNotesPreview" -> R.getcreditnotespreview env call
  "GetCreditNotesPreviewLines" -> R.getcreditnotespreviewlines env call
  "GetCreditNotesCreditNoteLines" -> R.getcreditnotescreditnotelines env call
  "GetCreditNotesId" -> R.getcreditnotesid env call
  "PostCreditNotesId" -> R.postcreditnotesid env call
  "PostCreditNotesIdVoid" -> R.postcreditnotesidvoid env call
  "PostCustomerSessions" -> R.postcustomersessions env call
  "GetCustomers" -> R.getcustomers env call
  "PostCustomers" -> R.postcustomers env call
  "GetCustomersSearch" -> R.getcustomerssearch env call
  "DeleteCustomersCustomer" -> R.deletecustomerscustomer env call
  "GetCustomersCustomer" -> R.getcustomerscustomer env call
  "PostCustomersCustomer" -> R.postcustomerscustomer env call
  "GetCustomersCustomerBalanceTransactions" -> R.getcustomerscustomerbalancetransactions env call
  "PostCustomersCustomerBalanceTransactions" -> R.postcustomerscustomerbalancetransactions env call
  "GetCustomersCustomerBalanceTransactionsTransaction" -> R.getcustomerscustomerbalancetransactionstransaction env call
  "PostCustomersCustomerBalanceTransactionsTransaction" -> R.postcustomerscustomerbalancetransactionstransaction env call
  "GetCustomersCustomerBankAccounts" -> R.getcustomerscustomerbankaccounts env call
  "PostCustomersCustomerBankAccounts" -> R.postcustomerscustomerbankaccounts env call
  "DeleteCustomersCustomerBankAccountsId" -> R.deletecustomerscustomerbankaccountsid env call
  "GetCustomersCustomerBankAccountsId" -> R.getcustomerscustomerbankaccountsid env call
  "PostCustomersCustomerBankAccountsId" -> R.postcustomerscustomerbankaccountsid env call
  "PostCustomersCustomerBankAccountsIdVerify" -> R.postcustomerscustomerbankaccountsidverify env call
  "GetCustomersCustomerCards" -> R.getcustomerscustomercards env call
  "PostCustomersCustomerCards" -> R.postcustomerscustomercards env call
  "DeleteCustomersCustomerCardsId" -> R.deletecustomerscustomercardsid env call
  "GetCustomersCustomerCardsId" -> R.getcustomerscustomercardsid env call
  "PostCustomersCustomerCardsId" -> R.postcustomerscustomercardsid env call
  "GetCustomersCustomerCashBalance" -> R.getcustomerscustomercashbalance env call
  "PostCustomersCustomerCashBalance" -> R.postcustomerscustomercashbalance env call
  "GetCustomersCustomerCashBalanceTransactions" -> R.getcustomerscustomercashbalancetransactions env call
  "GetCustomersCustomerCashBalanceTransactionsTransaction" -> R.getcustomerscustomercashbalancetransactionstransaction env call
  "DeleteCustomersCustomerDiscount" -> R.deletecustomerscustomerdiscount env call
  "GetCustomersCustomerDiscount" -> R.getcustomerscustomerdiscount env call
  "PostCustomersCustomerFundingInstructions" -> R.postcustomerscustomerfundinginstructions env call
  "GetCustomersCustomerPaymentMethods" -> R.getcustomerscustomerpaymentmethods env call
  "GetCustomersCustomerPaymentMethodsPaymentMethod" -> R.getcustomerscustomerpaymentmethodspaymentmethod env call
  "GetCustomersCustomerSources" -> R.getcustomerscustomersources env call
  "PostCustomersCustomerSources" -> R.postcustomerscustomersources env call
  "DeleteCustomersCustomerSourcesId" -> R.deletecustomerscustomersourcesid env call
  "GetCustomersCustomerSourcesId" -> R.getcustomerscustomersourcesid env call
  "PostCustomersCustomerSourcesId" -> R.postcustomerscustomersourcesid env call
  "PostCustomersCustomerSourcesIdVerify" -> R.postcustomerscustomersourcesidverify env call
  "GetCustomersCustomerSubscriptions" -> R.getcustomerscustomersubscriptions env call
  "PostCustomersCustomerSubscriptions" -> R.postcustomerscustomersubscriptions env call
  "DeleteCustomersCustomerSubscriptionsSubscriptionExposedId" -> R.deletecustomerscustomersubscriptionssubscriptionexposedid env call
  "GetCustomersCustomerSubscriptionsSubscriptionExposedId" -> R.getcustomerscustomersubscriptionssubscriptionexposedid env call
  "PostCustomersCustomerSubscriptionsSubscriptionExposedId" -> R.postcustomerscustomersubscriptionssubscriptionexposedid env call
  "DeleteCustomersCustomerSubscriptionsSubscriptionExposedIdDiscount" -> R.deletecustomerscustomersubscriptionssubscriptionexposediddiscount env call
  "GetCustomersCustomerSubscriptionsSubscriptionExposedIdDiscount" -> R.getcustomerscustomersubscriptionssubscriptionexposediddiscount env call
  "GetCustomersCustomerTaxIds" -> R.getcustomerscustomertaxids env call
  "PostCustomersCustomerTaxIds" -> R.postcustomerscustomertaxids env call
  "DeleteCustomersCustomerTaxIdsId" -> R.deletecustomerscustomertaxidsid env call
  "GetCustomersCustomerTaxIdsId" -> R.getcustomerscustomertaxidsid env call
  "GetDisputes" -> R.getdisputes env call
  "GetDisputesDispute" -> R.getdisputesdispute env call
  "PostDisputesDispute" -> R.postdisputesdispute env call
  "PostDisputesDisputeClose" -> R.postdisputesdisputeclose env call
  "GetEntitlementsActiveEntitlements" -> R.getentitlementsactiveentitlements env call
  "GetEntitlementsActiveEntitlementsId" -> R.getentitlementsactiveentitlementsid env call
  "GetEntitlementsFeatures" -> R.getentitlementsfeatures env call
  "PostEntitlementsFeatures" -> R.postentitlementsfeatures env call
  "GetEntitlementsFeaturesId" -> R.getentitlementsfeaturesid env call
  "PostEntitlementsFeaturesId" -> R.postentitlementsfeaturesid env call
  "PostEphemeralKeys" -> R.postephemeralkeys env call
  "DeleteEphemeralKeysKey" -> R.deleteephemeralkeyskey env call
  "GetEvents" -> R.getevents env call
  "GetEventsId" -> R.geteventsid env call
  "GetExchangeRates" -> R.getexchangerates env call
  "GetExchangeRatesRateId" -> R.getexchangeratesrateid env call
  "PostExternalAccountsId" -> R.postexternalaccountsid env call
  "GetFileLinks" -> R.getfilelinks env call
  "PostFileLinks" -> R.postfilelinks env call
  "GetFileLinksLink" -> R.getfilelinkslink env call
  "PostFileLinksLink" -> R.postfilelinkslink env call
  "GetFiles" -> R.getfiles env call
  "PostFiles" -> R.postfiles env call
  "GetFilesFile" -> R.getfilesfile env call
  "GetFinancialConnectionsAccounts" -> R.getfinancialconnectionsaccounts env call
  "GetFinancialConnectionsAccountsAccount" -> R.getfinancialconnectionsaccountsaccount env call
  "PostFinancialConnectionsAccountsAccountDisconnect" -> R.postfinancialconnectionsaccountsaccountdisconnect env call
  "GetFinancialConnectionsAccountsAccountOwners" -> R.getfinancialconnectionsaccountsaccountowners env call
  "PostFinancialConnectionsAccountsAccountRefresh" -> R.postfinancialconnectionsaccountsaccountrefresh env call
  "PostFinancialConnectionsAccountsAccountSubscribe" -> R.postfinancialconnectionsaccountsaccountsubscribe env call
  "PostFinancialConnectionsAccountsAccountUnsubscribe" -> R.postfinancialconnectionsaccountsaccountunsubscribe env call
  "PostFinancialConnectionsSessions" -> R.postfinancialconnectionssessions env call
  "GetFinancialConnectionsSessionsSession" -> R.getfinancialconnectionssessionssession env call
  "GetFinancialConnectionsTransactions" -> R.getfinancialconnectionstransactions env call
  "GetFinancialConnectionsTransactionsTransaction" -> R.getfinancialconnectionstransactionstransaction env call
  "GetForwardingRequests" -> R.getforwardingrequests env call
  "PostForwardingRequests" -> R.postforwardingrequests env call
  "GetForwardingRequestsId" -> R.getforwardingrequestsid env call
  "GetIdentityVerificationReports" -> R.getidentityverificationreports env call
  "GetIdentityVerificationReportsReport" -> R.getidentityverificationreportsreport env call
  "GetIdentityVerificationSessions" -> R.getidentityverificationsessions env call
  "PostIdentityVerificationSessions" -> R.postidentityverificationsessions env call
  "GetIdentityVerificationSessionsSession" -> R.getidentityverificationsessionssession env call
  "PostIdentityVerificationSessionsSession" -> R.postidentityverificationsessionssession env call
  "PostIdentityVerificationSessionsSessionCancel" -> R.postidentityverificationsessionssessioncancel env call
  "PostIdentityVerificationSessionsSessionRedact" -> R.postidentityverificationsessionssessionredact env call
  "GetInvoicePayments" -> R.getinvoicepayments env call
  "GetInvoicePaymentsInvoicePayment" -> R.getinvoicepaymentsinvoicepayment env call
  "GetInvoiceRenderingTemplates" -> R.getinvoicerenderingtemplates env call
  "GetInvoiceRenderingTemplatesTemplate" -> R.getinvoicerenderingtemplatestemplate env call
  "PostInvoiceRenderingTemplatesTemplateArchive" -> R.postinvoicerenderingtemplatestemplatearchive env call
  "PostInvoiceRenderingTemplatesTemplateUnarchive" -> R.postinvoicerenderingtemplatestemplateunarchive env call
  "GetInvoiceitems" -> R.getinvoiceitems env call
  "PostInvoiceitems" -> R.postinvoiceitems env call
  "DeleteInvoiceitemsInvoiceitem" -> R.deleteinvoiceitemsinvoiceitem env call
  "GetInvoiceitemsInvoiceitem" -> R.getinvoiceitemsinvoiceitem env call
  "PostInvoiceitemsInvoiceitem" -> R.postinvoiceitemsinvoiceitem env call
  "GetInvoices" -> R.getinvoices env call
  "PostInvoices" -> R.postinvoices env call
  "PostInvoicesCreatePreview" -> R.postinvoicescreatepreview env call
  "GetInvoicesSearch" -> R.getinvoicessearch env call
  "DeleteInvoicesInvoice" -> R.deleteinvoicesinvoice env call
  "GetInvoicesInvoice" -> R.getinvoicesinvoice env call
  "PostInvoicesInvoice" -> R.postinvoicesinvoice env call
  "PostInvoicesInvoiceAddLines" -> R.postinvoicesinvoiceaddlines env call
  "PostInvoicesInvoiceAttachPayment" -> R.postinvoicesinvoiceattachpayment env call
  "PostInvoicesInvoiceFinalize" -> R.postinvoicesinvoicefinalize env call
  "GetInvoicesInvoiceLines" -> R.getinvoicesinvoicelines env call
  "PostInvoicesInvoiceLinesLineItemId" -> R.postinvoicesinvoicelineslineitemid env call
  "PostInvoicesInvoiceMarkUncollectible" -> R.postinvoicesinvoicemarkuncollectible env call
  "PostInvoicesInvoicePay" -> R.postinvoicesinvoicepay env call
  "PostInvoicesInvoiceRemoveLines" -> R.postinvoicesinvoiceremovelines env call
  "PostInvoicesInvoiceSend" -> R.postinvoicesinvoicesend env call
  "PostInvoicesInvoiceUpdateLines" -> R.postinvoicesinvoiceupdatelines env call
  "PostInvoicesInvoiceVoid" -> R.postinvoicesinvoicevoid env call
  "GetIssuingAuthorizations" -> R.getissuingauthorizations env call
  "GetIssuingAuthorizationsAuthorization" -> R.getissuingauthorizationsauthorization env call
  "PostIssuingAuthorizationsAuthorization" -> R.postissuingauthorizationsauthorization env call
  "PostIssuingAuthorizationsAuthorizationApprove" -> R.postissuingauthorizationsauthorizationapprove env call
  "PostIssuingAuthorizationsAuthorizationDecline" -> R.postissuingauthorizationsauthorizationdecline env call
  "GetIssuingCardholders" -> R.getissuingcardholders env call
  "PostIssuingCardholders" -> R.postissuingcardholders env call
  "GetIssuingCardholdersCardholder" -> R.getissuingcardholderscardholder env call
  "PostIssuingCardholdersCardholder" -> R.postissuingcardholderscardholder env call
  "GetIssuingCards" -> R.getissuingcards env call
  "PostIssuingCards" -> R.postissuingcards env call
  "GetIssuingCardsCard" -> R.getissuingcardscard env call
  "PostIssuingCardsCard" -> R.postissuingcardscard env call
  "GetIssuingDisputes" -> R.getissuingdisputes env call
  "PostIssuingDisputes" -> R.postissuingdisputes env call
  "GetIssuingDisputesDispute" -> R.getissuingdisputesdispute env call
  "PostIssuingDisputesDispute" -> R.postissuingdisputesdispute env call
  "PostIssuingDisputesDisputeSubmit" -> R.postissuingdisputesdisputesubmit env call
  "GetIssuingPersonalizationDesigns" -> R.getissuingpersonalizationdesigns env call
  "PostIssuingPersonalizationDesigns" -> R.postissuingpersonalizationdesigns env call
  "GetIssuingPersonalizationDesignsPersonalizationDesign" -> R.getissuingpersonalizationdesignspersonalizationdesign env call
  "PostIssuingPersonalizationDesignsPersonalizationDesign" -> R.postissuingpersonalizationdesignspersonalizationdesign env call
  "GetIssuingPhysicalBundles" -> R.getissuingphysicalbundles env call
  "GetIssuingPhysicalBundlesPhysicalBundle" -> R.getissuingphysicalbundlesphysicalbundle env call
  "GetIssuingSettlementsSettlement" -> R.getissuingsettlementssettlement env call
  "PostIssuingSettlementsSettlement" -> R.postissuingsettlementssettlement env call
  "GetIssuingTokens" -> R.getissuingtokens env call
  "GetIssuingTokensToken" -> R.getissuingtokenstoken env call
  "PostIssuingTokensToken" -> R.postissuingtokenstoken env call
  "GetIssuingTransactions" -> R.getissuingtransactions env call
  "GetIssuingTransactionsTransaction" -> R.getissuingtransactionstransaction env call
  "PostIssuingTransactionsTransaction" -> R.postissuingtransactionstransaction env call
  "PostLinkAccountSessions" -> R.postlinkaccountsessions env call
  "GetLinkAccountSessionsSession" -> R.getlinkaccountsessionssession env call
  "GetLinkedAccounts" -> R.getlinkedaccounts env call
  "GetLinkedAccountsAccount" -> R.getlinkedaccountsaccount env call
  "PostLinkedAccountsAccountDisconnect" -> R.postlinkedaccountsaccountdisconnect env call
  "GetLinkedAccountsAccountOwners" -> R.getlinkedaccountsaccountowners env call
  "PostLinkedAccountsAccountRefresh" -> R.postlinkedaccountsaccountrefresh env call
  "GetMandatesMandate" -> R.getmandatesmandate env call
  "GetPaymentAttemptRecords" -> R.getpaymentattemptrecords env call
  "GetPaymentAttemptRecordsId" -> R.getpaymentattemptrecordsid env call
  "GetPaymentIntents" -> R.getpaymentintents env call
  "PostPaymentIntents" -> R.postpaymentintents env call
  "GetPaymentIntentsSearch" -> R.getpaymentintentssearch env call
  "GetPaymentIntentsIntent" -> R.getpaymentintentsintent env call
  "PostPaymentIntentsIntent" -> R.postpaymentintentsintent env call
  "GetPaymentIntentsIntentAmountDetailsLineItems" -> R.getpaymentintentsintentamountdetailslineitems env call
  "PostPaymentIntentsIntentApplyCustomerBalance" -> R.postpaymentintentsintentapplycustomerbalance env call
  "PostPaymentIntentsIntentCancel" -> R.postpaymentintentsintentcancel env call
  "PostPaymentIntentsIntentCapture" -> R.postpaymentintentsintentcapture env call
  "PostPaymentIntentsIntentConfirm" -> R.postpaymentintentsintentconfirm env call
  "PostPaymentIntentsIntentIncrementAuthorization" -> R.postpaymentintentsintentincrementauthorization env call
  "PostPaymentIntentsIntentVerifyMicrodeposits" -> R.postpaymentintentsintentverifymicrodeposits env call
  "GetPaymentLinks" -> R.getpaymentlinks env call
  "PostPaymentLinks" -> R.postpaymentlinks env call
  "GetPaymentLinksPaymentLink" -> R.getpaymentlinkspaymentlink env call
  "PostPaymentLinksPaymentLink" -> R.postpaymentlinkspaymentlink env call
  "GetPaymentLinksPaymentLinkLineItems" -> R.getpaymentlinkspaymentlinklineitems env call
  "GetPaymentMethodConfigurations" -> R.getpaymentmethodconfigurations env call
  "PostPaymentMethodConfigurations" -> R.postpaymentmethodconfigurations env call
  "GetPaymentMethodConfigurationsConfiguration" -> R.getpaymentmethodconfigurationsconfiguration env call
  "PostPaymentMethodConfigurationsConfiguration" -> R.postpaymentmethodconfigurationsconfiguration env call
  "GetPaymentMethodDomains" -> R.getpaymentmethoddomains env call
  "PostPaymentMethodDomains" -> R.postpaymentmethoddomains env call
  "GetPaymentMethodDomainsPaymentMethodDomain" -> R.getpaymentmethoddomainspaymentmethoddomain env call
  "PostPaymentMethodDomainsPaymentMethodDomain" -> R.postpaymentmethoddomainspaymentmethoddomain env call
  "PostPaymentMethodDomainsPaymentMethodDomainValidate" -> R.postpaymentmethoddomainspaymentmethoddomainvalidate env call
  "GetPaymentMethods" -> R.getpaymentmethods env call
  "PostPaymentMethods" -> R.postpaymentmethods env call
  "GetPaymentMethodsPaymentMethod" -> R.getpaymentmethodspaymentmethod env call
  "PostPaymentMethodsPaymentMethod" -> R.postpaymentmethodspaymentmethod env call
  "PostPaymentMethodsPaymentMethodAttach" -> R.postpaymentmethodspaymentmethodattach env call
  "PostPaymentMethodsPaymentMethodDetach" -> R.postpaymentmethodspaymentmethoddetach env call
  "GetPaymentRecords" -> R.getpaymentrecords env call
  "PostPaymentRecordsReportPayment" -> R.postpaymentrecordsreportpayment env call
  "GetPaymentRecordsId" -> R.getpaymentrecordsid env call
  "PostPaymentRecordsIdReportPaymentAttempt" -> R.postpaymentrecordsidreportpaymentattempt env call
  "PostPaymentRecordsIdReportPaymentAttemptCanceled" -> R.postpaymentrecordsidreportpaymentattemptcanceled env call
  "PostPaymentRecordsIdReportPaymentAttemptFailed" -> R.postpaymentrecordsidreportpaymentattemptfailed env call
  "PostPaymentRecordsIdReportPaymentAttemptGuaranteed" -> R.postpaymentrecordsidreportpaymentattemptguaranteed env call
  "PostPaymentRecordsIdReportPaymentAttemptInformational" -> R.postpaymentrecordsidreportpaymentattemptinformational env call
  "PostPaymentRecordsIdReportRefund" -> R.postpaymentrecordsidreportrefund env call
  "GetPayouts" -> R.getpayouts env call
  "PostPayouts" -> R.postpayouts env call
  "GetPayoutsPayout" -> R.getpayoutspayout env call
  "PostPayoutsPayout" -> R.postpayoutspayout env call
  "PostPayoutsPayoutCancel" -> R.postpayoutspayoutcancel env call
  "PostPayoutsPayoutReverse" -> R.postpayoutspayoutreverse env call
  "GetPlans" -> R.getplans env call
  "PostPlans" -> R.postplans env call
  "DeletePlansPlan" -> R.deleteplansplan env call
  "GetPlansPlan" -> R.getplansplan env call
  "PostPlansPlan" -> R.postplansplan env call
  "GetPrices" -> R.getprices env call
  "PostPrices" -> R.postprices env call
  "GetPricesSearch" -> R.getpricessearch env call
  "GetPricesPrice" -> R.getpricesprice env call
  "PostPricesPrice" -> R.postpricesprice env call
  "GetProductCatalogTrialOffers" -> R.getproductcatalogtrialoffers env call
  "PostProductCatalogTrialOffers" -> R.postproductcatalogtrialoffers env call
  "GetProductCatalogTrialOffersId" -> R.getproductcatalogtrialoffersid env call
  "PostProductCatalogTrialOffersId" -> R.postproductcatalogtrialoffersid env call
  "GetProducts" -> R.getproducts env call
  "PostProducts" -> R.postproducts env call
  "GetProductsSearch" -> R.getproductssearch env call
  "DeleteProductsId" -> R.deleteproductsid env call
  "GetProductsId" -> R.getproductsid env call
  "PostProductsId" -> R.postproductsid env call
  "GetProductsProductFeatures" -> R.getproductsproductfeatures env call
  "PostProductsProductFeatures" -> R.postproductsproductfeatures env call
  "DeleteProductsProductFeaturesId" -> R.deleteproductsproductfeaturesid env call
  "GetProductsProductFeaturesId" -> R.getproductsproductfeaturesid env call
  "GetPromotionCodes" -> R.getpromotioncodes env call
  "PostPromotionCodes" -> R.postpromotioncodes env call
  "GetPromotionCodesPromotionCode" -> R.getpromotioncodespromotioncode env call
  "PostPromotionCodesPromotionCode" -> R.postpromotioncodespromotioncode env call
  "GetQuotes" -> R.getquotes env call
  "PostQuotes" -> R.postquotes env call
  "GetQuotesQuote" -> R.getquotesquote env call
  "PostQuotesQuote" -> R.postquotesquote env call
  "PostQuotesQuoteAccept" -> R.postquotesquoteaccept env call
  "PostQuotesQuoteCancel" -> R.postquotesquotecancel env call
  "GetQuotesQuoteComputedUpfrontLineItems" -> R.getquotesquotecomputedupfrontlineitems env call
  "PostQuotesQuoteFinalize" -> R.postquotesquotefinalize env call
  "GetQuotesQuoteLineItems" -> R.getquotesquotelineitems env call
  "GetQuotesQuotePdf" -> R.getquotesquotepdf env call
  "GetRadarEarlyFraudWarnings" -> R.getradarearlyfraudwarnings env call
  "GetRadarEarlyFraudWarningsEarlyFraudWarning" -> R.getradarearlyfraudwarningsearlyfraudwarning env call
  "PostRadarPaymentEvaluations" -> R.postradarpaymentevaluations env call
  "GetRadarValueListItems" -> R.getradarvaluelistitems env call
  "PostRadarValueListItems" -> R.postradarvaluelistitems env call
  "DeleteRadarValueListItemsItem" -> R.deleteradarvaluelistitemsitem env call
  "GetRadarValueListItemsItem" -> R.getradarvaluelistitemsitem env call
  "GetRadarValueLists" -> R.getradarvaluelists env call
  "PostRadarValueLists" -> R.postradarvaluelists env call
  "DeleteRadarValueListsValueList" -> R.deleteradarvaluelistsvaluelist env call
  "GetRadarValueListsValueList" -> R.getradarvaluelistsvaluelist env call
  "PostRadarValueListsValueList" -> R.postradarvaluelistsvaluelist env call
  "GetRefunds" -> R.getrefunds env call
  "PostRefunds" -> R.postrefunds env call
  "GetRefundsRefund" -> R.getrefundsrefund env call
  "PostRefundsRefund" -> R.postrefundsrefund env call
  "PostRefundsRefundCancel" -> R.postrefundsrefundcancel env call
  "GetReportingReportRuns" -> R.getreportingreportruns env call
  "PostReportingReportRuns" -> R.postreportingreportruns env call
  "GetReportingReportRunsReportRun" -> R.getreportingreportrunsreportrun env call
  "GetReportingReportTypes" -> R.getreportingreporttypes env call
  "GetReportingReportTypesReportType" -> R.getreportingreporttypesreporttype env call
  "GetReviews" -> R.getreviews env call
  "GetReviewsReview" -> R.getreviewsreview env call
  "PostReviewsReviewApprove" -> R.postreviewsreviewapprove env call
  "GetSetupAttempts" -> R.getsetupattempts env call
  "GetSetupIntents" -> R.getsetupintents env call
  "PostSetupIntents" -> R.postsetupintents env call
  "GetSetupIntentsIntent" -> R.getsetupintentsintent env call
  "PostSetupIntentsIntent" -> R.postsetupintentsintent env call
  "PostSetupIntentsIntentCancel" -> R.postsetupintentsintentcancel env call
  "PostSetupIntentsIntentConfirm" -> R.postsetupintentsintentconfirm env call
  "PostSetupIntentsIntentVerifyMicrodeposits" -> R.postsetupintentsintentverifymicrodeposits env call
  "GetShippingRates" -> R.getshippingrates env call
  "PostShippingRates" -> R.postshippingrates env call
  "GetShippingRatesShippingRateToken" -> R.getshippingratesshippingratetoken env call
  "PostShippingRatesShippingRateToken" -> R.postshippingratesshippingratetoken env call
  "PostSigmaSavedQueriesId" -> R.postsigmasavedqueriesid env call
  "GetSigmaScheduledQueryRuns" -> R.getsigmascheduledqueryruns env call
  "GetSigmaScheduledQueryRunsScheduledQueryRun" -> R.getsigmascheduledqueryrunsscheduledqueryrun env call
  "PostSources" -> R.postsources env call
  "GetSourcesSource" -> R.getsourcessource env call
  "PostSourcesSource" -> R.postsourcessource env call
  "GetSourcesSourceMandateNotificationsMandateNotification" -> R.getsourcessourcemandatenotificationsmandatenotification env call
  "GetSourcesSourceSourceTransactions" -> R.getsourcessourcesourcetransactions env call
  "GetSourcesSourceSourceTransactionsSourceTransaction" -> R.getsourcessourcesourcetransactionssourcetransaction env call
  "PostSourcesSourceVerify" -> R.postsourcessourceverify env call
  "GetSubscriptionItems" -> R.getsubscriptionitems env call
  "PostSubscriptionItems" -> R.postsubscriptionitems env call
  "DeleteSubscriptionItemsItem" -> R.deletesubscriptionitemsitem env call
  "GetSubscriptionItemsItem" -> R.getsubscriptionitemsitem env call
  "PostSubscriptionItemsItem" -> R.postsubscriptionitemsitem env call
  "GetSubscriptionSchedules" -> R.getsubscriptionschedules env call
  "PostSubscriptionSchedules" -> R.postsubscriptionschedules env call
  "GetSubscriptionSchedulesSchedule" -> R.getsubscriptionschedulesschedule env call
  "PostSubscriptionSchedulesSchedule" -> R.postsubscriptionschedulesschedule env call
  "PostSubscriptionSchedulesScheduleCancel" -> R.postsubscriptionschedulesschedulecancel env call
  "PostSubscriptionSchedulesScheduleRelease" -> R.postsubscriptionschedulesschedulerelease env call
  "GetSubscriptions" -> R.getsubscriptions env call
  "PostSubscriptions" -> R.postsubscriptions env call
  "GetSubscriptionsSearch" -> R.getsubscriptionssearch env call
  "DeleteSubscriptionsSubscriptionExposedId" -> R.deletesubscriptionssubscriptionexposedid env call
  "GetSubscriptionsSubscriptionExposedId" -> R.getsubscriptionssubscriptionexposedid env call
  "PostSubscriptionsSubscriptionExposedId" -> R.postsubscriptionssubscriptionexposedid env call
  "DeleteSubscriptionsSubscriptionExposedIdDiscount" -> R.deletesubscriptionssubscriptionexposediddiscount env call
  "PostSubscriptionsSubscriptionMigrate" -> R.postsubscriptionssubscriptionmigrate env call
  "PostSubscriptionsSubscriptionPause" -> R.postsubscriptionssubscriptionpause env call
  "PostSubscriptionsSubscriptionResume" -> R.postsubscriptionssubscriptionresume env call
  "GetTaxAssociationsFind" -> R.gettaxassociationsfind env call
  "PostTaxCalculations" -> R.posttaxcalculations env call
  "GetTaxCalculationsCalculation" -> R.gettaxcalculationscalculation env call
  "GetTaxCalculationsCalculationLineItems" -> R.gettaxcalculationscalculationlineitems env call
  "GetTaxLocations" -> R.gettaxlocations env call
  "PostTaxLocations" -> R.posttaxlocations env call
  "GetTaxLocationsLocation" -> R.gettaxlocationslocation env call
  "GetTaxRegistrations" -> R.gettaxregistrations env call
  "PostTaxRegistrations" -> R.posttaxregistrations env call
  "GetTaxRegistrationsId" -> R.gettaxregistrationsid env call
  "PostTaxRegistrationsId" -> R.posttaxregistrationsid env call
  "GetTaxSettings" -> R.gettaxsettings env call
  "PostTaxSettings" -> R.posttaxsettings env call
  "PostTaxTransactionsCreateFromCalculation" -> R.posttaxtransactionscreatefromcalculation env call
  "PostTaxTransactionsCreateReversal" -> R.posttaxtransactionscreatereversal env call
  "GetTaxTransactionsTransaction" -> R.gettaxtransactionstransaction env call
  "GetTaxTransactionsTransactionLineItems" -> R.gettaxtransactionstransactionlineitems env call
  "GetTaxCodes" -> R.gettaxcodes env call
  "GetTaxCodesId" -> R.gettaxcodesid env call
  "GetTaxIds" -> R.gettaxids env call
  "PostTaxIds" -> R.posttaxids env call
  "DeleteTaxIdsId" -> R.deletetaxidsid env call
  "GetTaxIdsId" -> R.gettaxidsid env call
  "GetTaxRates" -> R.gettaxrates env call
  "PostTaxRates" -> R.posttaxrates env call
  "GetTaxRatesTaxRate" -> R.gettaxratestaxrate env call
  "PostTaxRatesTaxRate" -> R.posttaxratestaxrate env call
  "GetTerminalConfigurations" -> R.getterminalconfigurations env call
  "PostTerminalConfigurations" -> R.postterminalconfigurations env call
  "DeleteTerminalConfigurationsConfiguration" -> R.deleteterminalconfigurationsconfiguration env call
  "GetTerminalConfigurationsConfiguration" -> R.getterminalconfigurationsconfiguration env call
  "PostTerminalConfigurationsConfiguration" -> R.postterminalconfigurationsconfiguration env call
  "PostTerminalConnectionTokens" -> R.postterminalconnectiontokens env call
  "GetTerminalLocations" -> R.getterminallocations env call
  "PostTerminalLocations" -> R.postterminallocations env call
  "DeleteTerminalLocationsLocation" -> R.deleteterminallocationslocation env call
  "GetTerminalLocationsLocation" -> R.getterminallocationslocation env call
  "PostTerminalLocationsLocation" -> R.postterminallocationslocation env call
  "PostTerminalOnboardingLinks" -> R.postterminalonboardinglinks env call
  "GetTerminalReaders" -> R.getterminalreaders env call
  "PostTerminalReaders" -> R.postterminalreaders env call
  "DeleteTerminalReadersReader" -> R.deleteterminalreadersreader env call
  "GetTerminalReadersReader" -> R.getterminalreadersreader env call
  "PostTerminalReadersReader" -> R.postterminalreadersreader env call
  "PostTerminalReadersReaderCancelAction" -> R.postterminalreadersreadercancelaction env call
  "PostTerminalReadersReaderCollectInputs" -> R.postterminalreadersreadercollectinputs env call
  "PostTerminalReadersReaderCollectPaymentMethod" -> R.postterminalreadersreadercollectpaymentmethod env call
  "PostTerminalReadersReaderConfirmPaymentIntent" -> R.postterminalreadersreaderconfirmpaymentintent env call
  "PostTerminalReadersReaderProcessPaymentIntent" -> R.postterminalreadersreaderprocesspaymentintent env call
  "PostTerminalReadersReaderProcessSetupIntent" -> R.postterminalreadersreaderprocesssetupintent env call
  "PostTerminalReadersReaderRefundPayment" -> R.postterminalreadersreaderrefundpayment env call
  "PostTerminalReadersReaderSetReaderDisplay" -> R.postterminalreadersreadersetreaderdisplay env call
  "PostTerminalRefunds" -> R.postterminalrefunds env call
  "PostTestHelpersConfirmationTokens" -> R.posttesthelpersconfirmationtokens env call
  "PostTestHelpersCustomersCustomerFundCashBalance" -> R.posttesthelperscustomerscustomerfundcashbalance env call
  "PostTestHelpersIssuingAuthorizations" -> R.posttesthelpersissuingauthorizations env call
  "PostTestHelpersIssuingAuthorizationsAuthorizationCapture" -> R.posttesthelpersissuingauthorizationsauthorizationcapture env call
  "PostTestHelpersIssuingAuthorizationsAuthorizationExpire" -> R.posttesthelpersissuingauthorizationsauthorizationexpire env call
  "PostTestHelpersIssuingAuthorizationsAuthorizationFinalizeAmount" -> R.posttesthelpersissuingauthorizationsauthorizationfinalizeamount env call
  "PostTestHelpersIssuingAuthorizationsAuthorizationFraudChallengesRespond" -> R.posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespond env call
  "PostTestHelpersIssuingAuthorizationsAuthorizationIncrement" -> R.posttesthelpersissuingauthorizationsauthorizationincrement env call
  "PostTestHelpersIssuingAuthorizationsAuthorizationReverse" -> R.posttesthelpersissuingauthorizationsauthorizationreverse env call
  "PostTestHelpersIssuingCardsCardShippingDeliver" -> R.posttesthelpersissuingcardscardshippingdeliver env call
  "PostTestHelpersIssuingCardsCardShippingFail" -> R.posttesthelpersissuingcardscardshippingfail env call
  "PostTestHelpersIssuingCardsCardShippingReturn" -> R.posttesthelpersissuingcardscardshippingreturn env call
  "PostTestHelpersIssuingCardsCardShippingShip" -> R.posttesthelpersissuingcardscardshippingship env call
  "PostTestHelpersIssuingCardsCardShippingSubmit" -> R.posttesthelpersissuingcardscardshippingsubmit env call
  "PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignActivate" -> R.posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivate env call
  "PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignDeactivate" -> R.posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivate env call
  "PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignReject" -> R.posttesthelpersissuingpersonalizationdesignspersonalizationdesignreject env call
  "PostTestHelpersIssuingSettlements" -> R.posttesthelpersissuingsettlements env call
  "PostTestHelpersIssuingSettlementsSettlementComplete" -> R.posttesthelpersissuingsettlementssettlementcomplete env call
  "PostTestHelpersIssuingTransactionsCreateForceCapture" -> R.posttesthelpersissuingtransactionscreateforcecapture env call
  "PostTestHelpersIssuingTransactionsCreateUnlinkedRefund" -> R.posttesthelpersissuingtransactionscreateunlinkedrefund env call
  "PostTestHelpersIssuingTransactionsTransactionRefund" -> R.posttesthelpersissuingtransactionstransactionrefund env call
  "PostTestHelpersRefundsRefundExpire" -> R.posttesthelpersrefundsrefundexpire env call
  "PostTestHelpersTerminalReadersReaderPresentPaymentMethod" -> R.posttesthelpersterminalreadersreaderpresentpaymentmethod env call
  "PostTestHelpersTerminalReadersReaderSucceedInputCollection" -> R.posttesthelpersterminalreadersreadersucceedinputcollection env call
  "PostTestHelpersTerminalReadersReaderTimeoutInputCollection" -> R.posttesthelpersterminalreadersreadertimeoutinputcollection env call
  "GetTestHelpersTestClocks" -> R.gettesthelperstestclocks env call
  "PostTestHelpersTestClocks" -> R.posttesthelperstestclocks env call
  "DeleteTestHelpersTestClocksTestClock" -> R.deletetesthelperstestclockstestclock env call
  "GetTestHelpersTestClocksTestClock" -> R.gettesthelperstestclockstestclock env call
  "PostTestHelpersTestClocksTestClockAdvance" -> R.posttesthelperstestclockstestclockadvance env call
  "PostTestHelpersTreasuryInboundTransfersIdFail" -> R.posttesthelperstreasuryinboundtransfersidfail env call
  "PostTestHelpersTreasuryInboundTransfersIdReturn" -> R.posttesthelperstreasuryinboundtransfersidreturn env call
  "PostTestHelpersTreasuryInboundTransfersIdSucceed" -> R.posttesthelperstreasuryinboundtransfersidsucceed env call
  "PostTestHelpersTreasuryOutboundPaymentsId" -> R.posttesthelperstreasuryoutboundpaymentsid env call
  "PostTestHelpersTreasuryOutboundPaymentsIdFail" -> R.posttesthelperstreasuryoutboundpaymentsidfail env call
  "PostTestHelpersTreasuryOutboundPaymentsIdPost" -> R.posttesthelperstreasuryoutboundpaymentsidpost env call
  "PostTestHelpersTreasuryOutboundPaymentsIdReturn" -> R.posttesthelperstreasuryoutboundpaymentsidreturn env call
  "PostTestHelpersTreasuryOutboundTransfersOutboundTransfer" -> R.posttesthelperstreasuryoutboundtransfersoutboundtransfer env call
  "PostTestHelpersTreasuryOutboundTransfersOutboundTransferFail" -> R.posttesthelperstreasuryoutboundtransfersoutboundtransferfail env call
  "PostTestHelpersTreasuryOutboundTransfersOutboundTransferPost" -> R.posttesthelperstreasuryoutboundtransfersoutboundtransferpost env call
  "PostTestHelpersTreasuryOutboundTransfersOutboundTransferReturn" -> R.posttesthelperstreasuryoutboundtransfersoutboundtransferreturn env call
  "PostTestHelpersTreasuryReceivedCredits" -> R.posttesthelperstreasuryreceivedcredits env call
  "PostTestHelpersTreasuryReceivedDebits" -> R.posttesthelperstreasuryreceiveddebits env call
  "GetThreeDSecureAuthentications" -> R.getthreedsecureauthentications env call
  "PostThreeDSecureAuthentications" -> R.postthreedsecureauthentications env call
  "GetThreeDSecureAuthenticationsAuthentication" -> R.getthreedsecureauthenticationsauthentication env call
  "PostThreeDSecureAuthenticationsAuthenticationCancel" -> R.postthreedsecureauthenticationsauthenticationcancel env call
  "PostThreeDSecureAuthenticationsAuthenticationSubmit" -> R.postthreedsecureauthenticationsauthenticationsubmit env call
  "PostTokens" -> R.posttokens env call
  "GetTokensToken" -> R.gettokenstoken env call
  "GetTopups" -> R.gettopups env call
  "PostTopups" -> R.posttopups env call
  "GetTopupsTopup" -> R.gettopupstopup env call
  "PostTopupsTopup" -> R.posttopupstopup env call
  "PostTopupsTopupCancel" -> R.posttopupstopupcancel env call
  "GetTransfers" -> R.gettransfers env call
  "PostTransfers" -> R.posttransfers env call
  "GetTransfersIdReversals" -> R.gettransfersidreversals env call
  "PostTransfersIdReversals" -> R.posttransfersidreversals env call
  "GetTransfersTransfer" -> R.gettransferstransfer env call
  "PostTransfersTransfer" -> R.posttransferstransfer env call
  "GetTransfersTransferReversalsId" -> R.gettransferstransferreversalsid env call
  "PostTransfersTransferReversalsId" -> R.posttransferstransferreversalsid env call
  "GetTreasuryCreditReversals" -> R.gettreasurycreditreversals env call
  "PostTreasuryCreditReversals" -> R.posttreasurycreditreversals env call
  "GetTreasuryCreditReversalsCreditReversal" -> R.gettreasurycreditreversalscreditreversal env call
  "GetTreasuryDebitReversals" -> R.gettreasurydebitreversals env call
  "PostTreasuryDebitReversals" -> R.posttreasurydebitreversals env call
  "GetTreasuryDebitReversalsDebitReversal" -> R.gettreasurydebitreversalsdebitreversal env call
  "GetTreasuryFinancialAccounts" -> R.gettreasuryfinancialaccounts env call
  "PostTreasuryFinancialAccounts" -> R.posttreasuryfinancialaccounts env call
  "GetTreasuryFinancialAccountsFinancialAccount" -> R.gettreasuryfinancialaccountsfinancialaccount env call
  "PostTreasuryFinancialAccountsFinancialAccount" -> R.posttreasuryfinancialaccountsfinancialaccount env call
  "PostTreasuryFinancialAccountsFinancialAccountClose" -> R.posttreasuryfinancialaccountsfinancialaccountclose env call
  "GetTreasuryFinancialAccountsFinancialAccountFeatures" -> R.gettreasuryfinancialaccountsfinancialaccountfeatures env call
  "PostTreasuryFinancialAccountsFinancialAccountFeatures" -> R.posttreasuryfinancialaccountsfinancialaccountfeatures env call
  "GetTreasuryInboundTransfers" -> R.gettreasuryinboundtransfers env call
  "PostTreasuryInboundTransfers" -> R.posttreasuryinboundtransfers env call
  "GetTreasuryInboundTransfersId" -> R.gettreasuryinboundtransfersid env call
  "PostTreasuryInboundTransfersInboundTransferCancel" -> R.posttreasuryinboundtransfersinboundtransfercancel env call
  "GetTreasuryOutboundPayments" -> R.gettreasuryoutboundpayments env call
  "PostTreasuryOutboundPayments" -> R.posttreasuryoutboundpayments env call
  "GetTreasuryOutboundPaymentsId" -> R.gettreasuryoutboundpaymentsid env call
  "PostTreasuryOutboundPaymentsIdCancel" -> R.posttreasuryoutboundpaymentsidcancel env call
  "GetTreasuryOutboundTransfers" -> R.gettreasuryoutboundtransfers env call
  "PostTreasuryOutboundTransfers" -> R.posttreasuryoutboundtransfers env call
  "GetTreasuryOutboundTransfersOutboundTransfer" -> R.gettreasuryoutboundtransfersoutboundtransfer env call
  "PostTreasuryOutboundTransfersOutboundTransferCancel" -> R.posttreasuryoutboundtransfersoutboundtransfercancel env call
  "GetTreasuryReceivedCredits" -> R.gettreasuryreceivedcredits env call
  "GetTreasuryReceivedCreditsId" -> R.gettreasuryreceivedcreditsid env call
  "GetTreasuryReceivedDebits" -> R.gettreasuryreceiveddebits env call
  "GetTreasuryReceivedDebitsId" -> R.gettreasuryreceiveddebitsid env call
  "GetTreasuryTransactionEntries" -> R.gettreasurytransactionentries env call
  "GetTreasuryTransactionEntriesId" -> R.gettreasurytransactionentriesid env call
  "GetTreasuryTransactions" -> R.gettreasurytransactions env call
  "GetTreasuryTransactionsId" -> R.gettreasurytransactionsid env call
  "GetWebhookEndpoints" -> R.getwebhookendpoints env call
  "PostWebhookEndpoints" -> R.postwebhookendpoints env call
  "DeleteWebhookEndpointsWebhookEndpoint" -> R.deletewebhookendpointswebhookendpoint env call
  "GetWebhookEndpointsWebhookEndpoint" -> R.getwebhookendpointswebhookendpoint env call
  "PostWebhookEndpointsWebhookEndpoint" -> R.postwebhookendpointswebhookendpoint env call
  _ -> pure (Left ("Unknown Stripe endpoint: " <> name))
