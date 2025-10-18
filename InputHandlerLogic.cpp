#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"
#include "Components/InputComponent.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
    
    // Handle movement based on input
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn && MovementInput.Size() > 0.0f)
    {
        const FVector MoveDirection = FVector(MovementInput.X, MovementInput.Y, 0.0f);
        ControlledPawn->AddMovementInput(MoveDirection, 1.0f);
    }
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (UInputComponent* PlayerInputComponent = Cast<UInputComponent>(InputComponent))
    {
        // Bind movement events
        PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);

        // Bind look events
        PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

        // Bind action events
        PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        MovementInput.Y = Value;
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        MovementInput.X = Value;
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    AddControllerPitchInput(Value);
}

void APlayerInputHandler::Turn(float Value)
{
    AddControllerYawInput(Value);
}

void APlayerInputHandler::Jump()
{
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn)
    {
        ControlledPawn->Jump();
    }
}

void APlayerInputHandler::Fire()
{
    // Add firing logic here
    // For example, spawn a projectile or trigger an animation
}