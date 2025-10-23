// Fill this file with Unreal Engine Player Input Handler implementation
#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "Engine/World.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    // Add input mapping context
    if (APlayerController* PC = Cast<APlayerController>(GetController()))
    {
        if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PC->GetLocalPlayer()))
        {
            // Add your input mapping context here
            // Subsystem->AddMappingContext(InputMappingContext, 0);
        }
    }
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent);

    if (EnhancedInputComponent)
    {
        // Binding input actions
        EnhancedInputComponent->BindAction("MoveForward", ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
        EnhancedInputComponent->BindAction("MoveRight", ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
        EnhancedInputComponent->BindAction("LookUp", ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUp);
        EnhancedInputComponent->BindAction("Turn", ETriggerEvent::Triggered, this, &APlayerInputHandler::Turn);
        EnhancedInputComponent->BindAction("Jump", ETriggerEvent::Triggered, this, &APlayerInputHandler::Jump);
        EnhancedInputComponent->BindAction("Fire", ETriggerEvent::Triggered, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    MoveForwardValue = Value;
    
    // Add movement logic here
    if (Controller != nullptr)
    {
        // Find out which way is forward
        const FRotator Rotation = Controller->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get forward vector
        const FVector ForwardDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);

        // Add movement
        AddMovementInput(ForwardDirection, Value);
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    MoveRightValue = Value;
    
    // Add movement logic here
    if (Controller != nullptr)
    {
        // Find out which way is right
        const FRotator Rotation = Controller->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get right vector 
        const FVector RightDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);

        // Add movement
        AddMovementInput(RightDirection, Value);
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    LookUpValue = Value;
    
    // Add look up/down logic here
    AddControllerPitchInput(Value);
}

void APlayerInputHandler::Turn(float Value)
{
    TurnValue = Value;
    
    // Add turn logic here
    AddControllerYawInput(Value);
}

void APlayerInputHandler::Jump()
{
    // Add jump logic here
    ACharacter* Character = Cast<ACharacter>(GetPawn());
    if (Character)
    {
        Character->Jump();
    }
}

void APlayerInputHandler::Fire()
{
    // Add fire logic here
    // This could trigger a weapon system or other action
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Fire input received!"));
    }
}