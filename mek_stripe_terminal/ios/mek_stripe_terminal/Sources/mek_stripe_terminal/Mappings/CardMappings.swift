import Foundation
import StripeTerminal

extension CardDetails {
    func toApi() -> CardDetailsApi {
        return CardDetailsApi(
            brand: cardBrandToApi(brand),
            country: country,
            expMonth: expMonth.toInt64(),
            expYear: expYear.toInt64(),
            funding: cardFundingToApi(funding),
            last4: last4
        )
    }
}

func cardBrandToApi(_ value: String?) -> CardBrandApi? {
    switch value {
    case "amex":
        return .amex
    case "diners":
        return .dinersClub
    case "discover":
        return .discover
    case "jcb":
        return .jcb
    case "mastercard":
        return .masterCard
    case "unionpay":
        return .unionPay
    case "visa":
        return .visa
    case "interac":
        return .interac
    case "eftpos_au":
        return .eftposAu
    default:
        return nil
    }
}

func cardFundingToApi(_ value: String?) -> CardFundingTypeApi? {
    switch value {
    case "credit":
        return .credit
    case "debit":
        return .debit
    case "prepaid":
        return .prepaid
    default:
        return nil
    }
}

extension CardPresentDetails {
    func toApi() -> CardPresentDetailsApi {
        return CardPresentDetailsApi(
            brand: cardBrandToApi(brand),
            country: country,
            expMonth: expMonth.toInt64(),
            expYear: expYear.toInt64(),
            funding: cardFundingToApi(funding),
            last4: last4,
            cardholderName: cardholderName,
            emvAuthData: emvAuthData,
            generatedCard: generatedCard,
            incrementalAuthorizationStatus: incrementalAuthorizationStatus.toApi(),
            networks: nil,
            receipt: receipt?.toApi()
        )
    }
}

extension PaymentMethodCardPresentDetails {
    func toApi() -> CardPresentDetailsApi {
        return CardPresentDetailsApi(
            brand: cardBrandToApi(brand),
            country: country,
            expMonth: expMonth?.toInt64() ?? 0,
            expYear: expYear?.toInt64() ?? 0,
            funding: cardFundingToApi(funding),
            last4: last4,
            cardholderName: cardholderName,
            emvAuthData: nil,
            generatedCard: nil,
            incrementalAuthorizationStatus: nil,
            networks: networks?.toApi(),
            receipt: nil
        )
    }
}

extension IncrementalAuthorizationStatus {
    func toApi() -> IncrementalAuthorizationStatusApi? {
        switch self {
        case .unknown:
            return nil
        case .notSupported:
            return .notSupported
        case .supported:
            return .supported
        @unknown default:
            return nil
        }
    }
}

extension SCPNetworks {
    func toApi() -> CardNetworksApi {
        return CardNetworksApi(
            available: available?.compactMap { cardBrandToApi($0) } ?? [],
            preferred: preferred
        )
    }
}

extension ReceiptDetails {
    func toApi() -> ReceiptDetailsApi {
        return ReceiptDetailsApi(
            accountType: accountType,
            applicationPreferredName: applicationPreferredName,
            authorizationCode: authorizationCode,
            authorizationResponseCode: authorizationResponseCode,
            applicationCryptogram: applicationCryptogram,
            dedicatedFileName: dedicatedFileName,
            transactionStatusInformation: transactionStatusInformation,
            terminalVerificationResults: terminalVerificationResults
        )
    }
}

// PARAMS

extension CardPresentParametersApi {
    func toHost() throws -> CardPresentParameters {
        let b = CardPresentParametersBuilder()
        if let it = captureMethod { b.setCaptureMethod(it.toHost()) }
        if let it = requestedPriority { b.setRequestedPriority(it.toHost()) }
        if let it = requestExtendedAuthorization { b.setRequestExtendedAuthorization(it) }
        if let it = requestIncrementalAuthorizationSupport { b.setRequestIncrementalAuthorizationSupport(it) }
        return try b.build()
    }
}

extension CardPresentCaptureMethodApi {
    func toHost() -> CardPresentCaptureMethod {
        switch self {
        case .manualPreferred:
            return .manualPreferred
        }
    }
}

extension CardPresentRoutingApi {
    func toHost() -> CardPresentRouting {
        switch self {
        case .domestic:
            return .domestic
        case .international:
            return .international
        }
    }
}
