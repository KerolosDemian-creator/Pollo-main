import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/auth/data/repo/auth_repo.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_state.dart';

class SendOtpCubit extends Cubit<SendOtpState> {
  SendOtpCubit({required this.authRepo}) : super(const SendOtpState.initial());
  final AuthRepo authRepo;
  Future<void> sendOtp({required String email}) async {
    emit(const SendOtpState.loading());
    final data = await authRepo.sentOtp(email: email);
    data.fold((error) => emit(SendOtpState.error(error: error.message)),
        (otp) => emit(SendOtpState.success(message: otp.message)));
  }
}
