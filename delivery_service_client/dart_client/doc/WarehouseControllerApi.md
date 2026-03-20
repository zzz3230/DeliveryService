# openapi.api.WarehouseControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create**](WarehouseControllerApi.md#create) | **POST** /warehouse/create | 
[**getAll**](WarehouseControllerApi.md#getall) | **GET** /warehouse/list | 


# **create**
> WarehouseDto create(createWarehouseRequest)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWarehouseControllerApi();
final CreateWarehouseRequest createWarehouseRequest = ; // CreateWarehouseRequest | 

try {
    final response = api.create(createWarehouseRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WarehouseControllerApi->create: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createWarehouseRequest** | [**CreateWarehouseRequest**](CreateWarehouseRequest.md)|  | 

### Return type

[**WarehouseDto**](WarehouseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAll**
> BuiltList<WarehouseDto> getAll()



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWarehouseControllerApi();

try {
    final response = api.getAll();
    print(response);
} on DioException catch (e) {
    print('Exception when calling WarehouseControllerApi->getAll: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;WarehouseDto&gt;**](WarehouseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

