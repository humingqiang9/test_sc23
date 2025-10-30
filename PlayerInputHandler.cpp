#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Enable character input
	bUseControllerRotationPitch = false;
	bUseControllerRotationYaw = false;
	bUseControllerRotationRoll = false;

	// Configure character movement
	GetCharacterMovement()->bOrientRotationToMovement = true;
	GetCharacterMovement()->RotationRate = FRotator(0.0f, 540.0f, 0.0f);
	GetCharacterMovement()->MaxWalkSpeed = 600.0f;

	// Set up input mapping context
	static ConstructorHelpers::FObjectFinder<UInputMappingContext> InputMappingObj(TEXT("/Game/Input/PlayerInputMapping"));
	if (InputMappingObj.Succeeded())
	{
		InputMappingContext = InputMappingObj.Object;
	}

	// Set up input actions
	static ConstructorHelpers::FObjectFinder<UInputAction> MoveForwardActionObj(TEXT("/Game/Input/Actions/IA_MoveForward"));
	if (MoveForwardActionObj.Succeeded())
	{
		MoveForwardAction = MoveForwardActionObj.Object;
	}

	static ConstructorHelpers::FObjectFinder<UInputAction> MoveRightActionObj(TEXT("/Game/Input/Actions/IA_MoveRight"));
	if (MoveRightActionObj.Succeeded())
	{
		MoveRightAction = MoveRightActionObj.Object;
	}

	static ConstructorHelpers::FObjectFinder<UInputAction> LookUpActionObj(TEXT("/Game/Input/Actions/IA_LookUp"));
	if (LookUpActionObj.Succeeded())
	{
		LookUpAction = LookUpActionObj.Object;
	}

	static ConstructorHelpers::FObjectFinder<UInputAction> TurnActionObj(TEXT("/Game/Input/Actions/IA_Turn"));
	if (TurnActionObj.Succeeded())
	{
		TurnAction = TurnActionObj.Object;
	}

	static ConstructorHelpers::FObjectFinder<UInputAction> JumpActionObj(TEXT("/Game/Input/Actions/IA_Jump"));
	if (JumpActionObj.Succeeded())
	{
		JumpAction = JumpActionObj.Object;
	}
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Get the enhanced input component
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerInputComponent))
	{
		// Bind actions
		if (MoveForwardAction)
		{
			EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
		}

		if (MoveRightAction)
		{
			EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
		}

		if (LookUpAction)
		{
			EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUp);
		}

		if (TurnAction)
		{
			EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Turn);
		}

		if (JumpAction)
		{
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &ACharacter::Jump);
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Completed, this, &ACharacter::StopJumping);
		}
	}
	else
	{
		UE_LOG(LogTemp, Error, TEXT("APlayerInputHandler::SetupPlayerInputComponent - PlayerInputComponent is not of type UEnhancedInputComponent!"));
	}
}

// Input functions
void APlayerInputHandler::MoveForward(float Value)
{
	if (Controller && Value != 0.0f)
	{
		// Find out which way is forward
		const FRotator Rotation = Controller->GetControlRotation();
		const FRotator YawRotation(0, Rotation.Yaw, 0);

		// Get forward vector
		const FVector ForwardDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);

		// Add movement in that direction
		AddMovementInput(ForwardDirection, Value);
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Controller && Value != 0.0f)
	{
		// Find out which way is right
		const FRotator Rotation = Controller->GetControlRotation();
		const FRotator YawRotation(0, Rotation.Yaw, 0);
	
		// Get right vector 
		const FVector RightDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);

		// Add movement in that direction
		AddMovementInput(RightDirection, Value);
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	if (Controller && Value != 0.0f)
	{
		AddControllerPitchInput(Value);
	}
}

void APlayerInputHandler::Turn(float Value)
{
	if (Controller && Value != 0.0f)
	{
		AddControllerYawInput(Value);
	}
}

void APlayerInputHandler::Jump()
{
	// The jump functionality is already handled by the enhanced input binding
	// This function can be used for additional jump logic if needed
}