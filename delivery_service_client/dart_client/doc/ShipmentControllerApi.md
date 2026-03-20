# openapi.api.ShipmentControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create1**](ShipmentControllerApi.md#create1) | **POST** /api/v1/shipment/create | 
[**list**](ShipmentControllerApi.md#list) | **GET** /api/v1/shipment/list | 


# **create1**
> ShipmentDto create1(createShipmentRequest)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getShipmentControllerApi();
final CreateShipmentRequest createShipmentRequest = ; // CreateShipmentRequest | 

try {
    final response = api.create1(createShipmentRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ShipmentControllerApi->create1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createShipmentRequest** | [**CreateShipmentRequest**](CreateShipmentRequest.md)|  | 

### Return type

[**ShipmentDto**](ShipmentDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list**
> BuiltList<ShipmentView> list()



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getShipmentControllerApi();

try {
    final response = api.list();
    print(response);
} on DioException catch (e) {
    print('Exception when calling ShipmentControllerApi->list: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;ShipmentView&gt;**](ShipmentView.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

