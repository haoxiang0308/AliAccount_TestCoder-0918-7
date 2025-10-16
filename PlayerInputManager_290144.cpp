#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "Components/InputComponent.h"

// Sets default values for this character's properties
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Create the input mapping context and actions
	static ConstructorHelpers::FObjectFinder<UInputMappingContext> MappingContextObj(TEXT("/Game/Input/PlayerInputMap"));
	DefaultMappingContext = MappingContextObj.Object;

	static ConstructorHelpers::FObjectFinder<UInputAction> IA_MoveForward(TEXT("/Game/Input/Actions/IA_MoveForward"));
	MoveForwardAction = IA_MoveForward.Object;

	static ConstructorHelpers::FObjectFinder<UInputAction> IA_MoveRight(TEXT("/Game/Input/Actions/IA_MoveRight"));
	MoveRightAction = IA_MoveRight.Object;

	static ConstructorHelpers::FObjectFinder<UInputAction> IA_LookUp(TEXT("/Game/Input/Actions/IA_LookUp"));
	LookUpAction = IA_LookUp.Object;

	static ConstructorHelpers::FObjectFinder<UInputAction> IA_Turn(TEXT("/Game/Input/Actions/IA_Turn"));
	TurnAction = IA_Turn.Object;

	static ConstructorHelpers::FObjectFinder<UInputAction> IA_Jump(TEXT("/Game/Input/Actions/IA_Jump"));
	JumpActionInput = IA_Jump.Object;

	static ConstructorHelpers::FObjectFinder<UInputAction> IA_Fire(TEXT("/Game/Input/Actions/IA_Fire"));
	FireActionInput = IA_Fire.Object;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	// Add input mapping
	if (APlayerController* PlayerController = Cast<APlayerController>(Controller))
	{
		if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
		{
			Subsystem->AddMappingContext(DefaultMappingContext, 0);
		}
	}

	// Bind input actions
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Movement
		EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
		EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);

		// Looking
		EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUp);
		EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Turn);

		// Actions
		EnhancedInputComponent->BindAction(JumpActionInput, ETriggerEvent::Started, this, &APlayerInputHandler::JumpAction);
		EnhancedInputComponent->BindAction(FireActionInput, ETriggerEvent::Started, this, &APlayerInputHandler::FireAction);
	}
	else
	{
		UE_LOG(LogTemp, Error, TEXT("'%s' Failed to find an Enhanced Input Component!"), *GetName());
	}
}

// Input callback functions
void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add camera look up/down
		AddControllerPitchInput(Value);
	}
}

void APlayerInputHandler::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add camera turn left/right
		AddControllerYawInput(Value);
	}
}

void APlayerInputHandler::JumpAction()
{
	// Handle jump action
	Jump();
}

void APlayerInputHandler::FireAction()
{
	// Handle fire action - implement firing logic here
	UE_LOG(LogTemp, Warning, TEXT("Fire action triggered!"));
}