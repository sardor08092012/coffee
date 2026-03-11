import 'dart:io';

import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/core/usecase/usecase.dart';
import 'package:coffee/src/core/utils/color_print.dart';
import 'package:coffee/src/features/home/data/models/product_model.dart';
import 'package:coffee/src/features/home/domain/usecase/create_product_use_case.dart';
import 'package:coffee/src/features/home/domain/usecase/get_products_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'home_cubit.dart';

class HomeState {
  HomeStatus status;
  String? errorText;
  List<ProductModel>? productModel;
  HomeState({this.status = HomeStatus.intial, this.errorText, this.productModel});
}

enum HomeStatus { intial, loading, error, loaded }
